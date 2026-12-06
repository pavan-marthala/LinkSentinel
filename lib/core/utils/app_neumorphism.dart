import 'package:link_sentinel/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// How a [NeuSurface] looks.
enum NeuStyle {
  /// Pops out of the page: dark shadow bottom-right, light shadow top-left.
  raised,

  /// Pressed into the page: the same two shadows drawn inside the shape.
  pressed,

  /// Sits flush with the page, no shadow.
  flat,
}

/// Soft UI (neumorphism) surface that reads its colours from [AppColors].
///
/// ```dart
/// NeuSurface(                       // card
///   padding: const EdgeInsets.all(16),
///   child: Text('bit.ly/3xYzAb'),
/// )
///
/// NeuSurface(style: NeuStyle.pressed, ...)   // URL box, input, safety list
/// NeuSurface(color: context.appColors.vanilla, radius: 999, ...) // chip
/// NeuSurface(color: context.appColors.primary, ...)              // primary button
/// ```
class NeuSurface extends StatelessWidget {
  const NeuSurface({
    super.key,
    required this.child,
    this.style = NeuStyle.raised,
    this.radius = 20,
    this.distance = 6,
    this.blur = 14,
    this.color,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final NeuStyle style;
  final double radius;

  /// How far each shadow is offset from the shape.
  final double distance;
  final double blur;

  /// Fill colour. Defaults to the page surface so the shadows blend in.
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final fill = color ?? c.surfaceLight;
    final borderRadius = BorderRadius.circular(radius);

    // A coloured fill (e.g. the indigo primary button) casts a tinted shadow
    // instead of the neutral one.
    final darkShadow = color == null ? c.shadowDark : c.shadowPrimary;

    Widget body = Padding(padding: padding ?? EdgeInsets.zero, child: child);

    if (onTap != null) {
      body = Material(
        type: MaterialType.transparency,
        child: InkWell(borderRadius: borderRadius, onTap: onTap, child: body),
      );
    }

    switch (style) {
      case NeuStyle.raised:
        return DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: borderRadius,
            boxShadow: [
              BoxShadow(
                color: darkShadow,
                offset: Offset(distance, distance),
                blurRadius: blur,
              ),
              BoxShadow(
                color: c.shadowLight,
                offset: Offset(-distance, -distance),
                blurRadius: blur,
              ),
            ],
          ),
          child: body,
        );
      case NeuStyle.pressed:
        return CustomPaint(
          foregroundPainter: _InsetShadowPainter(
            radius: borderRadius,
            dark: c.shadowDark,
            light: c.shadowLight,
            distance: distance * 0.65,
            blur: blur * 0.7,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(color: fill, borderRadius: borderRadius),
            child: body,
          ),
        );
      case NeuStyle.flat:
        return DecoratedBox(
          decoration: BoxDecoration(color: fill, borderRadius: borderRadius),
          child: body,
        );
    }
  }
}

/// Flutter's [BoxShadow] cannot be inset, so the "pressed" look is painted by
/// clipping to the shape and blurring a frame cut out of it.
class _InsetShadowPainter extends CustomPainter {
  _InsetShadowPainter({
    required this.radius,
    required this.dark,
    required this.light,
    required this.distance,
    required this.blur,
  });

  final BorderRadius radius;
  final Color dark;
  final Color light;
  final double distance;
  final double blur;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final shape = radius.toRRect(rect);

    canvas.save();
    canvas.clipRRect(shape);

    void inset(Color color, Offset offset) {
      final frame = Path.combine(
        PathOperation.difference,
        Path()..addRect(rect.inflate(blur * 4 + distance * 2)),
        Path()..addRRect(shape.shift(offset)),
      );
      canvas.drawPath(
        frame,
        Paint()
          ..color = color
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur / 2),
      );
    }

    inset(dark, Offset(distance, distance));
    inset(light, Offset(-distance, -distance));
    canvas.restore();
  }

  @override
  bool shouldRepaint(_InsetShadowPainter old) =>
      old.radius != radius ||
      old.dark != dark ||
      old.light != light ||
      old.distance != distance ||
      old.blur != blur;
}
