import "dart:ui" show SemanticsRole;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/widgets/surfaces.dart';
import '../features/notifications/presentation/notifications_controller.dart';
import 'theme/web_layout.dart';

/// Solid navigation outside the route navigator, so moving between viewport
/// sizes leaves the current route, form controllers and scrollables mounted.
class WebWorkspaceShell extends ConsumerStatefulWidget {
  const WebWorkspaceShell({required this.path, required this.child, super.key});

  final String path;
  final Widget child;

  @override
  ConsumerState<WebWorkspaceShell> createState() => _WebWorkspaceShellState();
}

class _WebWorkspaceShellState extends ConsumerState<WebWorkspaceShell> {
  @override
  Widget build(BuildContext context) {
    final path = widget.path;
    final width = MediaQuery.sizeOf(context).width;
    final scheme = Theme.of(context).colorScheme;
    final visible = width >= WebLayout.railBreakpoint;
    final expanded = width >= WebLayout.sidebarBreakpoint;
    final unread = visible
        ? ref.watch(unreadNotificationCountProvider).asData?.value ?? 0
        : 0;
    final destinations = [
      (path == '/', '/', 'Overview', Icons.space_dashboard_outlined),
      (
        path.startsWith('/groups') || path.startsWith('/bills'),
        '/groups',
        'Groups',
        Icons.groups_outlined,
      ),
      (path == '/activity', '/activity', 'Activity', Icons.history),
    ];

    return Scaffold(
      body: Row(
        children: [
          if (visible)
            SizedBox(
              width: expanded ? 240 : 72,
              child: Semantics(
                role: SemanticsRole.navigation,
                child: Material(
                  color: scheme.surface,
                  child: SafeArea(
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            expanded ? 24 : 8,
                            24,
                            8,
                            28,
                          ),
                          child: Align(
                            alignment: expanded
                                ? Alignment.centerLeft
                                : Alignment.center,
                            child: expanded
                                ? const BrandWordmark(width: 96)
                                : const BrandMark(size: 32),
                          ),
                        ),
                        Expanded(
                          child: ListView(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            children: [
                              for (final (selected, route, label, icon)
                                  in destinations)
                                _Destination(
                                  selected: selected,
                                  expanded: expanded,
                                  label: label,
                                  icon: icon,
                                  onTap: () => context.go(route),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            children: [
                              _Destination(
                                selected: path == '/notifications',
                                expanded: expanded,
                                label: 'Notifications',
                                icon: Icons.notifications_outlined,
                                badge: unread,
                                onTap: () => context.go('/notifications'),
                              ),
                              _Destination(
                                selected: path.startsWith('/profile'),
                                expanded: expanded,
                                label: 'Profile',
                                icon: Icons.person_outline,
                                onTap: () => context.go('/profile'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (visible) VerticalDivider(width: 1, color: scheme.outlineVariant),
          Expanded(
            key: const ValueKey('workspace-content'),
            child: Semantics(
              role: SemanticsRole.main,
              container: true,
              explicitChildNodes: true,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}

class _Destination extends StatelessWidget {
  const _Destination({
    required this.selected,
    required this.expanded,
    required this.label,
    required this.icon,
    required this.onTap,
    this.badge = 0,
  });

  final bool selected;
  final bool expanded;
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;
    final accessibleLabel = badge > 0
        ? '$badge unread ${badge == 1 ? 'notification' : 'notifications'}'
        : label;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              selected: selected,
              button: true,
              label: accessibleLabel,
              onTap: onTap,
              excludeSemantics: true,
              child: Tooltip(
                message: badge > 0 || !expanded ? accessibleLabel : '',
                child: Material(
                  color: selected
                      ? scheme.primaryContainer
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(12),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 48),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: expanded ? 12 : 0,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: expanded
                              ? MainAxisAlignment.start
                              : MainAxisAlignment.center,
                          children: [
                            Badge.count(
                              count: badge,
                              isLabelVisible: badge > 0,
                              child: Icon(icon, size: 22, color: color),
                            ),
                            if (expanded) ...[
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  label,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: color,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
