import 'package:material_ui/material_ui.dart';

@immutable
class AppGradients extends ThemeExtension<AppGradients> {
  final LinearGradient primary;
  final LinearGradient primaryReverse;
  final LinearGradient primaryVertical;
  final LinearGradient secondary;
  final LinearGradient secondaryReverse;
  final LinearGradient glass;
  final LinearGradient glassReverse;
  final LinearGradient glassVertical;
  final LinearGradient purpleRose;
  final LinearGradient rosePurple;
  final LinearGradient purpleIndigo;
  final LinearGradient roseDeep;
  final LinearGradient backgroundDark;
  final LinearGradient backgroundLight;
  final LinearGradient surface;
  final LinearGradient glassOverlay;
  final LinearGradient glassOverlaySubtle;
  final LinearGradient overlayBottom;
  final LinearGradient overlayTop;
  final LinearGradient shimmer;
  final LinearGradient welcomeBox;
  final LinearGradient passwordWeak;
  final LinearGradient passwordMedium;
  final LinearGradient passwordStrong;

  const AppGradients({
    required this.primary,
    required this.primaryReverse,
    required this.primaryVertical,
    required this.secondary,
    required this.secondaryReverse,
    required this.glass,
    required this.glassReverse,
    required this.glassVertical,
    required this.purpleRose,
    required this.rosePurple,
    required this.purpleIndigo,
    required this.roseDeep,
    required this.backgroundDark,
    required this.backgroundLight,
    required this.surface,
    required this.glassOverlay,
    required this.glassOverlaySubtle,
    required this.overlayBottom,
    required this.overlayTop,
    required this.shimmer,
    required this.welcomeBox,
    required this.passwordWeak,
    required this.passwordMedium,
    required this.passwordStrong,
  });

  static final dark = AppGradients(
    primary: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFEEEBDA), Color(0xFFD9D5BC)],
    ),
    primaryReverse: const LinearGradient(
      begin: Alignment.centerRight,
      end: Alignment.centerLeft,
      colors: [Color(0xFFEEEBDA), Color(0xFFD9D5BC)],
    ),
    primaryVertical: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFEEEBDA), Color(0xFFD9D5BC)],
    ),
    secondary: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFF434874), Color(0xFF5A5F94)],
    ),
    secondaryReverse: const LinearGradient(
      begin: Alignment.centerRight,
      end: Alignment.centerLeft,
      colors: [Color(0xFF434874), Color(0xFF5A5F94)],
    ),
    glass: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF32365A), Color(0xFF1F2140)],
    ),
    glassReverse: const LinearGradient(
      begin: Alignment.bottomRight,
      end: Alignment.topLeft,
      colors: [Color(0xFF32365A), Color(0xFF1F2140)],
    ),
    glassVertical: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF32365A), Color(0xFF1F2140)],
    ),
    purpleRose: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFF6F4E8), Color(0xFFD9D5BC)],
    ),
    rosePurple: const LinearGradient(
      begin: Alignment.bottomRight,
      end: Alignment.topLeft,
      colors: [Color(0xFFF6F4E8), Color(0xFFD9D5BC)],
    ),
    purpleIndigo: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF5A5F94), Color(0xFFEEEBDA)],
    ),
    roseDeep: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFD9D5BC), Color(0xFF8F8A66)],
    ),
    backgroundDark: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF282B4A), Color(0xFF2F3254)],
    ),
    backgroundLight: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF2F3254), Color(0xFF363A60)],
    ),
    surface: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF363A60), Color(0xFF3E4270)],
    ),
    glassOverlay: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFFEEEBDA).withValues(alpha: 0.18),
        const Color(0xFFD9D5BC).withValues(alpha: 0.18),
      ],
    ),
    glassOverlaySubtle: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFFEEEBDA).withValues(alpha: 0.08),
        const Color(0xFFD9D5BC).withValues(alpha: 0.08),
      ],
    ),
    overlayBottom: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.transparent, Color(0xFF282B4A)],
      stops: [0.0, 0.92],
    ),
    overlayTop: const LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [Colors.transparent, Color(0xFF282B4A)],
      stops: [0.0, 0.92],
    ),
    shimmer: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFF2F3254), Color(0xFF363A60), Color(0xFF2F3254)],
      stops: [0.3, 0.5, 0.7],
    ),
    welcomeBox: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFFEEEBDA).withValues(alpha: 0.10),
        const Color(0xFF5A5F94).withValues(alpha: 0.10),
      ],
    ),
    passwordWeak: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFF28B82), Color(0xFFD4574E)],
    ),
    passwordMedium: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFF2B84B), Color(0xFFC98A1E)],
    ),
    passwordStrong: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFF6FD3A6), Color(0xFF3FA878)],
    ),
  );

  static final light = AppGradients(
    primary: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFF4A4F80), Color(0xFF282B4A)],
    ),
    primaryReverse: const LinearGradient(
      begin: Alignment.centerRight,
      end: Alignment.centerLeft,
      colors: [Color(0xFF4A4F80), Color(0xFF282B4A)],
    ),
    primaryVertical: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF4A4F80), Color(0xFF282B4A)],
    ),
    secondary: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFEEEBDA), Color(0xFFCFCAA8)],
    ),
    secondaryReverse: const LinearGradient(
      begin: Alignment.centerRight,
      end: Alignment.centerLeft,
      colors: [Color(0xFFEEEBDA), Color(0xFFCFCAA8)],
    ),
    glass: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFFFFF), Color(0xFFEAEAEA)],
    ),
    glassReverse: const LinearGradient(
      begin: Alignment.bottomRight,
      end: Alignment.topLeft,
      colors: [Color(0xFFFFFFFF), Color(0xFFEAEAEA)],
    ),
    glassVertical: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFFFFFF), Color(0xFFEAEAEA)],
    ),
    purpleRose: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF9AA0C8), Color(0xFF282B4A)],
    ),
    rosePurple: const LinearGradient(
      begin: Alignment.bottomRight,
      end: Alignment.topLeft,
      colors: [Color(0xFF9AA0C8), Color(0xFF282B4A)],
    ),
    purpleIndigo: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF6F76A8), Color(0xFF4A4F80)],
    ),
    roseDeep: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF282B4A), Color(0xFF171934)],
    ),
    backgroundDark: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFF2F2F2), Color(0xFFE8E8E8)],
    ),
    backgroundLight: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFFFFFF), Color(0xFFF2F2F2)],
    ),
    surface: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFFFFF), Color(0xFFE8E8E8)],
    ),
    glassOverlay: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFF4A4F80).withValues(alpha: 0.12),
        const Color(0xFF282B4A).withValues(alpha: 0.12),
      ],
    ),
    glassOverlaySubtle: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFF4A4F80).withValues(alpha: 0.06),
        const Color(0xFF282B4A).withValues(alpha: 0.06),
      ],
    ),
    overlayBottom: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.transparent, Color(0xFFF2F2F2)],
      stops: [0.0, 0.92],
    ),
    overlayTop: const LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [Colors.transparent, Color(0xFFF2F2F2)],
      stops: [0.0, 0.92],
    ),
    shimmer: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFDEDEDE), Color(0xFFEAEAEA), Color(0xFFDEDEDE)],
      stops: [0.3, 0.5, 0.7],
    ),
    welcomeBox: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFF4A4F80).withValues(alpha: 0.08),
        const Color(0xFF6F76A8).withValues(alpha: 0.08),
      ],
    ),
    passwordWeak: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFB3261E), Color(0xFF7A1912)],
    ),
    passwordMedium: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFFB26A00), Color(0xFF8A5300)],
    ),
    passwordStrong: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFF2F7D5B), Color(0xFF1F6B4F)],
    ),
  );

  @override
  AppGradients copyWith({
    LinearGradient? primary,
    LinearGradient? primaryReverse,
    LinearGradient? primaryVertical,
    LinearGradient? secondary,
    LinearGradient? secondaryReverse,
    LinearGradient? glass,
    LinearGradient? glassReverse,
    LinearGradient? glassVertical,
    LinearGradient? purpleRose,
    LinearGradient? rosePurple,
    LinearGradient? purpleIndigo,
    LinearGradient? roseDeep,
    LinearGradient? backgroundDark,
    LinearGradient? backgroundLight,
    LinearGradient? surface,
    LinearGradient? glassOverlay,
    LinearGradient? glassOverlaySubtle,
    LinearGradient? overlayBottom,
    LinearGradient? overlayTop,
    LinearGradient? shimmer,
    LinearGradient? welcomeBox,
    LinearGradient? passwordWeak,
    LinearGradient? passwordMedium,
    LinearGradient? passwordStrong,
  }) {
    return AppGradients(
      primary: primary ?? this.primary,
      primaryReverse: primaryReverse ?? this.primaryReverse,
      primaryVertical: primaryVertical ?? this.primaryVertical,
      secondary: secondary ?? this.secondary,
      secondaryReverse: secondaryReverse ?? this.secondaryReverse,
      glass: glass ?? this.glass,
      glassReverse: glassReverse ?? this.glassReverse,
      glassVertical: glassVertical ?? this.glassVertical,
      purpleRose: purpleRose ?? this.purpleRose,
      rosePurple: rosePurple ?? this.rosePurple,
      purpleIndigo: purpleIndigo ?? this.purpleIndigo,
      roseDeep: roseDeep ?? this.roseDeep,
      backgroundDark: backgroundDark ?? this.backgroundDark,
      backgroundLight: backgroundLight ?? this.backgroundLight,
      surface: surface ?? this.surface,
      glassOverlay: glassOverlay ?? this.glassOverlay,
      glassOverlaySubtle: glassOverlaySubtle ?? this.glassOverlaySubtle,
      overlayBottom: overlayBottom ?? this.overlayBottom,
      overlayTop: overlayTop ?? this.overlayTop,
      shimmer: shimmer ?? this.shimmer,
      welcomeBox: welcomeBox ?? this.welcomeBox,
      passwordWeak: passwordWeak ?? this.passwordWeak,
      passwordMedium: passwordMedium ?? this.passwordMedium,
      passwordStrong: passwordStrong ?? this.passwordStrong,
    );
  }

  @override
  AppGradients lerp(covariant ThemeExtension<AppGradients>? other, double t) {
    if (other is! AppGradients) return this;
    return AppGradients(
      primary: LinearGradient.lerp(primary, other.primary, t)!,
      primaryReverse: LinearGradient.lerp(
        primaryReverse,
        other.primaryReverse,
        t,
      )!,
      primaryVertical: LinearGradient.lerp(
        primaryVertical,
        other.primaryVertical,
        t,
      )!,
      secondary: LinearGradient.lerp(secondary, other.secondary, t)!,
      secondaryReverse: LinearGradient.lerp(
        secondaryReverse,
        other.secondaryReverse,
        t,
      )!,
      glass: LinearGradient.lerp(glass, other.glass, t)!,
      glassReverse: LinearGradient.lerp(glassReverse, other.glassReverse, t)!,
      glassVertical: LinearGradient.lerp(
        glassVertical,
        other.glassVertical,
        t,
      )!,
      purpleRose: LinearGradient.lerp(purpleRose, other.purpleRose, t)!,
      rosePurple: LinearGradient.lerp(rosePurple, other.rosePurple, t)!,
      purpleIndigo: LinearGradient.lerp(purpleIndigo, other.purpleIndigo, t)!,
      roseDeep: LinearGradient.lerp(roseDeep, other.roseDeep, t)!,
      backgroundDark: LinearGradient.lerp(
        backgroundDark,
        other.backgroundDark,
        t,
      )!,
      backgroundLight: LinearGradient.lerp(
        backgroundLight,
        other.backgroundLight,
        t,
      )!,
      surface: LinearGradient.lerp(surface, other.surface, t)!,
      glassOverlay: LinearGradient.lerp(glassOverlay, other.glassOverlay, t)!,
      glassOverlaySubtle: LinearGradient.lerp(
        glassOverlaySubtle,
        other.glassOverlaySubtle,
        t,
      )!,
      overlayBottom: LinearGradient.lerp(
        overlayBottom,
        other.overlayBottom,
        t,
      )!,
      overlayTop: LinearGradient.lerp(overlayTop, other.overlayTop, t)!,
      shimmer: LinearGradient.lerp(shimmer, other.shimmer, t)!,
      welcomeBox: LinearGradient.lerp(welcomeBox, other.welcomeBox, t)!,
      passwordWeak: LinearGradient.lerp(passwordWeak, other.passwordWeak, t)!,
      passwordMedium: LinearGradient.lerp(
        passwordMedium,
        other.passwordMedium,
        t,
      )!,
      passwordStrong: LinearGradient.lerp(
        passwordStrong,
        other.passwordStrong,
        t,
      )!,
    );
  }
}
