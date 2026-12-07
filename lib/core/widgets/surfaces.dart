import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../app/theme/web_layout.dart';

/// Rows that belong together, on one surface with hairline dividers — instead
/// of a separate card for every row (DECISIONS D-59).
class ListGroup extends StatelessWidget {
  const ListGroup({required this.children, this.dividerIndent = 16, super.key});

  final List<Widget> children;

  /// Where row dividers start; set it past a leading avatar so the line runs
  /// under the text, not the picture.
  final double dividerIndent;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusLg),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(indent: dividerIndent),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// A section label above content, with an optional quiet action at the end.
class SectionHeader extends StatelessWidget {
  const SectionHeader(
    this.title, {
    this.action,
    this.padding = const EdgeInsets.fromLTRB(4, kSpace * 3, 4, kSpace),
    super.key,
  });

  final String title;
  final Widget? action;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: kIsWeb
                    ? theme.textTheme.titleLarge
                    : theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
              ),
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

/// A status in words with a small dot of its colour — colour is never the
/// only signal (spec §11).
class StatusLabel extends StatelessWidget {
  const StatusLabel(this.text, {required this.color, this.style, super.key});

  final String text;
  final Color color;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final base = style ?? Theme.of(context).textTheme.bodySmall;

    final resolved = base?.copyWith(color: color, fontWeight: FontWeight.w500);
    final lineHeight =
        (resolved?.fontSize ?? 13) *
        (resolved?.height ?? 1.4) *
        MediaQuery.textScalerOf(context).scale(1);

    // The text is plain (and wraps on a narrow row); the dot sits in its
    // left padding, centred on the first line.
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(text, style: resolved),
        ),
        Positioned(
          left: 0,
          top: (lineHeight - 6) / 2,
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ],
    );
  }
}

/// A small neutral tag, e.g. "Default". Quieter than a Badge, which is kept
/// for counts that need attention.
class Tag extends StatelessWidget {
  const Tag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(kRadiusSm),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// An inline note: context the user should read, but not an error.
class InfoNote extends StatelessWidget {
  const InfoNote({
    required this.message,
    this.icon = Icons.info_outline,
    super.key,
  });

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(kSpace * 1.5),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(kRadiusMd),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: kSpace * 1.5),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Keeps a page's content to a readable column on tablets and desktop, and
/// does nothing on a phone.
class ContentWidth extends StatelessWidget {
  const ContentWidth({
    required this.child,
    this.maxWidth = kContentMaxWidth,
    super.key,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// The approved lowercase web wordmark, tinted for the current theme.
///
/// The alpha masks come from the original navy raster in the rebrand pack.
class BrandWordmark extends StatelessWidget {
  const BrandWordmark({this.width = 112, super.key});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/brand/wordmark-mask.png',
      width: width,
      height: width * 348 / 814,
      color: Theme.of(context).colorScheme.primary,
      semanticLabel: 'hati',
    );
  }
}

/// The approved split-h on web and the original app icon on native.
class BrandMark extends StatelessWidget {
  const BrandMark({this.size = 40, this.color, super.key});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Theme.of(context).colorScheme.primary;
    if (kIsWeb) {
      return Image.asset(
        'assets/brand/mark-mask.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
        color: tint,
        excludeFromSemantics: true,
      );
    }
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _BrandMarkPainter(tint),
      ),
    );
  }
}

class _BrandMarkPainter extends CustomPainter {
  const _BrandMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Proportions taken from the 1024px icon: radius 222, gap 62, offset 77.
    final unit = size.width / 520;
    final radius = 222 * unit;
    final gap = 31 * unit;
    final slide = 38 * unit;
    final centre = size.center(Offset.zero);
    final paint = Paint()..color = color;

    // Left half, slid down.
    canvas.drawArc(
      Rect.fromCircle(center: centre.translate(-gap, slide), radius: radius),
      math.pi / 2,
      math.pi,
      true,
      paint,
    );
    // Right half, slid up.
    canvas.drawArc(
      Rect.fromCircle(center: centre.translate(gap, -slide), radius: radius),
      -math.pi / 2,
      math.pi,
      true,
      paint,
    );
  }

  @override
  bool shouldRepaint(_BrandMarkPainter old) => old.color != color;
}

/// A quiet surface for a section related by task or meaning.
class Panel extends StatelessWidget {
  const Panel({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: padding, child: child),
  );
}

/// A stable, nonanimated loading surface without placeholder financial data.
class SurfacePlaceholder extends StatelessWidget {
  const SurfacePlaceholder({required this.label, this.height = 84, super.key});

  final String label;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: label,
      liveRegion: true,
      child: Panel(
        child: Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            height: height - 40,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final width in [116.0, 72.0]) ...[
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(kRadiusSm),
                    ),
                    child: SizedBox(width: width, height: 10),
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Constrains the scroll viewport and footer for web forms while leaving
/// native layouts alone.
class FormColumn extends StatelessWidget {
  const FormColumn({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return child;
    return Align(
      alignment: Alignment.topCenter,
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: WebLayout.formWidth),
        child: child,
      ),
    );
  }
}

/// Keeps identity readable next to an exact amount, even in a narrow pane.
class FinancialRow extends StatelessWidget {
  const FinancialRow({
    required this.icon,
    required this.title,
    required this.detail,
    required this.amount,
    this.status,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String detail;
  final Widget amount;
  final Widget? status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(kRadiusSm),
                ),
                child: Icon(icon, size: 18, color: scheme.onSurfaceVariant),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final textScale =
                      MediaQuery.textScalerOf(context).scale(16) / 16;
                  final stacked = constraints.maxWidth < 236 * textScale;
                  final identity = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(detail, style: secondary),
                      if (status != null) ...[
                        const SizedBox(height: 6),
                        status!,
                      ],
                    ],
                  );
                  if (stacked) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [identity, const SizedBox(height: 8), amount],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: identity),
                      const SizedBox(width: 12),
                      amount,
                    ],
                  );
                },
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
