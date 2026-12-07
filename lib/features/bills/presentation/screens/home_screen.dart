import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/semantic_colors.dart';
import '../../../../app/theme/web_layout.dart';
import '../../../../core/money/money.dart';
import '../../../../core/push/push_prompt.dart';
import '../../../../core/widgets/amount_field.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/surfaces.dart';
import '../../../notifications/presentation/widgets/notification_bell.dart';
import '../../domain/bill_models.dart';
import '../bills_controller.dart';

/// Home (spec §10): what you owe, what you are owed, and what needs doing.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balances = ref.watch(myBalancesProvider);
    final openShares = ref.watch(myOpenSharesProvider);

    if (kIsWeb) {
      return _Overview(
        balances: balances,
        shares: openShares,
        refresh: () async {
          ref
            ..invalidate(myBalancesProvider)
            ..invalidate(myOpenSharesProvider);
          await ref.read(myBalancesProvider.future);
        },
        retryBalances: () => ref.invalidate(myBalancesProvider),
        retryShares: () => ref.invalidate(myOpenSharesProvider),
      );
    }

    return Scaffold(
      appBar: AppBar(
        // On wide screens the navigation rail already carries the mark.
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (MediaQuery.sizeOf(context).width < 840) ...[
              const BrandMark(size: 22),
              const SizedBox(width: 10),
            ],
            const Text('Hati'),
          ],
        ),
        actions: [
          const NotificationBell(),
          IconButton(
            tooltip: 'Profile',
            onPressed: () => context.push('/profile'),
            icon: CircleAvatar(
              radius: 15,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHigh,
              child: Icon(
                Icons.person_outline,
                size: 18,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: kSpace),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref
            ..invalidate(myBalancesProvider)
            ..invalidate(myOpenSharesProvider);
          await ref.read(myBalancesProvider.future);
        },
        child: balances.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => ErrorRetry(
            message: 'Could not load your balances.',
            onRetry: () => ref.invalidate(myBalancesProvider),
          ),
          data: (groups) {
            final owed = Money(
              groups.fold(0, (t, g) => t + g.owedToMe.centavos),
            );
            final owing = Money(
              groups.fold(0, (t, g) => t + g.owedByMe.centavos),
            );
            final shares = openShares.asData?.value ?? const <OpenShare>[];

            if (groups.isEmpty) {
              return ListView(
                children: [
                  const SizedBox(height: kSpace * 8),
                  EmptyState(
                    icon: Icons.groups_outlined,
                    title: 'Nothing here yet',
                    message:
                        'Make a group, invite your barkada, and add your first '
                        'shared bill.',
                    actionLabel: 'Go to groups',
                    onAction: () => context.go('/groups'),
                  ),
                ],
              );
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                ContentWidth(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Web only: turning on notifications (D-72).
                      const PushPrompt(),
                      _BalanceHeader(owing: owing, owed: owed),

                      if (shares.isNotEmpty) ...[
                        const SectionHeader('Needs your attention'),
                        ListGroup(
                          dividerIndent: 68,
                          children: [
                            for (final share in shares)
                              _OpenShareRow(share: share),
                          ],
                        ),
                      ],

                      const SectionHeader('By group'),
                      ListGroup(
                        children: [
                          for (final group in groups)
                            _GroupBalanceRow(balance: group),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Where you stand: what you owe and what you are owed, side by side.
///
/// Deliberately not a net figure — Hati never offsets one debt against
/// another (spec §2), so a net number would invite paying the wrong amount.
class _BalanceHeader extends StatelessWidget {
  const _BalanceHeader({required this.owing, required this.owed});

  final Money owing;
  final Money owed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final money = context.money;
    final square = owing.isZero && owed.isZero;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: kSpace * 1.5),
        if (square) ...[
          Text("You're all square!", style: theme.textTheme.headlineSmall),
          const SizedBox(height: kSpace / 2),
          Text(
            'Nothing to settle anywhere. Enjoy it.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: kSpace * 2),
        ],
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(kRadiusLg),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _Side(
                    label: 'You owe',
                    amount: owing,
                    colour: money.owe,
                    icon: Icons.north_east,
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  color: theme.colorScheme.outlineVariant,
                ),
                Expanded(
                  child: _Side(
                    label: "You're owed",
                    amount: owed,
                    colour: money.owed,
                    icon: Icons.south_west,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Side extends StatelessWidget {
  const _Side({
    required this.label,
    required this.amount,
    required this.colour,
    required this.icon,
  });

  final String label;
  final Money amount;
  final Color colour;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Icon plus label, so the direction never rests on colour
              // alone (spec §11).
              Icon(icon, size: 14, color: colour),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: kSpace),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: AmountText(
              amount,
              style: theme.textTheme.headlineSmall,
              color: amount.isZero
                  ? theme.colorScheme.onSurfaceVariant
                  : colour,
              semanticsPrefix: label,
            ),
          ),
        ],
      ),
    );
  }
}

class _OpenShareRow extends StatelessWidget {
  const _OpenShareRow({required this.share});

  final OpenShare share;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (kIsWeb) {
      final pending = share.isAwaitingConfirmation;
      final color = pending ? context.money.pending : context.money.owe;
      return FinancialRow(
        icon: pending ? Icons.schedule : Icons.receipt_long_outlined,
        title: share.billTitle,
        detail: pending
            ? '${share.groupName} · waiting on ${share.payerName}'
            : '${share.groupName} · pay ${share.payerName}',
        status: StatusLabel(
          pending ? 'Awaiting confirmation' : 'You owe',
          color: color,
        ),
        amount: AmountText(
          share.amount,
          style: theme.textTheme.titleSmall,
          color: color,
        ),
        onTap: () => context.push('/bills/${share.billId}'),
      );
    }

    return ListTile(
      onTap: () => context.push('/bills/${share.billId}'),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: share.isAwaitingConfirmation
              ? context.money.pendingContainer
              : context.money.oweContainer,
          borderRadius: BorderRadius.circular(kRadiusMd),
        ),
        child: Icon(
          share.isAwaitingConfirmation
              ? Icons.schedule
              : Icons.payments_outlined,
          size: 18,
          color: share.isAwaitingConfirmation
              ? context.money.pending
              : context.money.owe,
        ),
      ),
      title: Text(share.billTitle),
      subtitle: Text(
        share.isAwaitingConfirmation
            ? '${share.groupName} · waiting on ${share.payerName}'
            : '${share.groupName} · pay ${share.payerName}',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: AmountText(
        share.amount,
        style: theme.textTheme.titleSmall,
        color: share.isAwaitingConfirmation
            ? context.money.pending
            : context.money.owe,
      ),
    );
  }
}

class _GroupBalanceRow extends StatelessWidget {
  const _GroupBalanceRow({required this.balance});

  final GroupBalance balance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final net = balance.net;

    final (label, colour) = switch (true) {
      _ when balance.isSquare => (
        kIsWeb ? 'All settled' : 'All square',
        theme.colorScheme.onSurfaceVariant,
      ),
      _ when net.isPositive => ('owed to you', context.money.owed),
      _ when net.isNegative => ('you owe', context.money.owe),
      _ => ('balanced out', theme.colorScheme.onSurfaceVariant),
    };

    if (kIsWeb) {
      return FinancialRow(
        icon: Icons.groups_outlined,
        title: balance.groupName,
        detail: label,
        amount: balance.isSquare
            ? const SizedBox.shrink()
            : AmountText(
                net,
                showSign: true,
                color: colour,
                style: theme.textTheme.titleSmall,
              ),
        onTap: () => context.push('/groups/${balance.groupId}'),
      );
    }

    return ListTile(
      onTap: () => context.push('/groups/${balance.groupId}'),
      title: Text(balance.groupName),
      subtitle: balance.isSquare
          ? Text(label, style: theme.textTheme.bodySmall)
          : Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(color: colour),
            ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!balance.isSquare)
            AmountText(
              net.abs,
              style: theme.textTheme.titleSmall,
              color: colour,
            ),
          const SizedBox(width: 4),
          Icon(
            Icons.chevron_right,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({
    required this.balances,
    required this.shares,
    required this.refresh,
    required this.retryBalances,
    required this.retryShares,
  });

  final AsyncValue<List<GroupBalance>> balances;
  final AsyncValue<List<OpenShare>> shares;
  final Future<void> Function() refresh;
  final VoidCallback retryBalances;
  final VoidCallback retryShares;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final compact = MediaQuery.sizeOf(context).width < WebLayout.railBreakpoint;
    final groups = balances.value;
    final attention = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('Needs your attention'),
        shares.when(
          loading: () => const SurfacePlaceholder(
            label: 'Loading items that need your attention',
          ),
          error: (_, _) => ErrorRetry(
            message: "Couldn't load your open bills.",
            onRetry: retryShares,
          ),
          data: (items) => items.isEmpty
              ? const Panel(
                  child: Text('Nothing needs your attention right now.'),
                )
              : ListGroup(
                  dividerIndent: 68,
                  children: [
                    for (final item in items) _OpenShareRow(share: item),
                  ],
                ),
        ),
      ],
    );
    final groupSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          'Your groups',
          action: TextButton(
            onPressed: () => context.go('/groups'),
            child: const Text('See all'),
          ),
        ),
        balances.when(
          loading: () =>
              const SurfacePlaceholder(label: 'Loading group balances'),
          error: (_, _) =>
              const Panel(child: Text('Group balances are unavailable.')),
          data: (items) => items.isEmpty
              ? const Panel(
                  child: Text('Create a group to start sharing expenses.'),
                )
              : ListGroup(
                  children: [
                    for (final group in items) _GroupBalanceRow(balance: group),
                  ],
                ),
        ),
      ],
    );

    return Scaffold(
      appBar: compact
          ? AppBar(
              title: const BrandWordmark(width: 88),
              actions: [
                const NotificationBell(),
                IconButton(
                  tooltip: 'Profile',
                  onPressed: () => context.push('/profile'),
                  icon: const Icon(Icons.person_outline),
                ),
                const SizedBox(width: 8),
              ],
            )
          : null,
      body: RefreshIndicator(
        onRefresh: refresh,
        child: ListView(
          key: const PageStorageKey('overview-scroll'),
          padding: WebLayout.gutters(context),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ContentWidth(
              maxWidth: WebLayout.maxContent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      compact ? 'Your overview' : 'Overview',
                      style: theme.textTheme.headlineLarge,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const PushPrompt(),
                  if (groups != null)
                    _FinancialSummary(groups: groups)
                  else if (balances.hasError)
                    ErrorRetry(
                      message: "Couldn't load your balances.",
                      onRetry: retryBalances,
                    )
                  else
                    const SurfacePlaceholder(
                      label: 'Loading balances',
                      height: 164,
                    ),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth <
                          WebLayout.dashboardBreakpoint) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [attention, groupSection],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 5, child: attention),
                          const SizedBox(width: 24),
                          Expanded(flex: 4, child: groupSection),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FinancialSummary extends StatelessWidget {
  const _FinancialSummary({required this.groups});

  final List<GroupBalance> groups;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var owed = Money.zero;
    var owing = Money.zero;
    for (final group in groups) {
      owed += group.owedToMe;
      owing += group.owedByMe;
    }
    final net = owed - owing;
    final totals = [
      _Total(label: 'You owe', value: owing, color: context.money.owe),
      _Total(label: 'You are owed', value: owed, color: context.money.owed),
    ];
    final headline = _Total(
      label: 'Net balance',
      value: net,
      signed: true,
      description: owing.isZero && owed.isZero
          ? "You're all settled!"
          : 'What you’re owed minus what you owe.',
      style: theme.textTheme.displayMedium,
    );
    return Panel(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scaled = MediaQuery.textScalerOf(context).scale(16) / 16;
          final gross = constraints.maxWidth >= 340 * scaled
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: totals.first),
                    const SizedBox(width: 16),
                    Expanded(child: totals.last),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    totals.first,
                    const SizedBox(height: 16),
                    totals.last,
                  ],
                );
          if (constraints.maxWidth >= 780 * scaled) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: headline),
                const SizedBox(width: 24),
                Expanded(flex: 6, child: gross),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              headline,
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              gross,
            ],
          );
        },
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({
    required this.label,
    required this.value,
    this.color,
    this.signed = false,
    this.description,
    this.style,
  });

  final String label;
  final Money value;
  final Color? color;
  final bool signed;
  final String? description;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final caption = description;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelLarge?.copyWith(color: muted)),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: AmountText(
            value,
            style: style ?? theme.textTheme.headlineSmall,
            color: value.isZero ? null : color,
            showSign: signed,
          ),
        ),
        if (caption != null) ...[
          const SizedBox(height: 4),
          Text(
            caption,
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ],
      ],
    );
  }
}
