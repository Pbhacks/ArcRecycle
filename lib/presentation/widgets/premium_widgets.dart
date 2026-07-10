import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/config/premium_themes.dart';

// ============================================================================
// PREMIUM ANIMATED BACKGROUND - Moving gradient orbs with blur
// ============================================================================

class PremiumWavesBackground extends StatefulWidget {
  final Widget child;
  final bool enableParticles;

  const PremiumWavesBackground({
    super.key,
    required this.child,
    this.enableParticles = true,
  });

  @override
  State<PremiumWavesBackground> createState() => _PremiumWavesBackgroundState();
}

class _PremiumWavesBackgroundState extends State<PremiumWavesBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late AnimationController _controller3;
  late AnimationController _controller4;
  late AnimationController _controller5;

  @override
  void initState() {
    super.initState();
    _controller1 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
    _controller2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
    _controller3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
    _controller4 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    )..repeat(reverse: true);
    _controller5 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    _controller4.dispose();
    _controller5.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: isDark ? PremiumColors.surfaceDark : Colors.white,
      child: Stack(
        children: [
          // Animated gradient orbs
          if (widget.enableParticles) ...[
            AnimatedBuilder(
              animation: Listenable.merge([_controller1, _controller2, _controller3, _controller4, _controller5]),
              builder: (context, _) {
                return CustomPaint(
                  painter: _GradientOrbsPainter(
                    progress1: _controller1.value,
                    progress2: _controller2.value,
                    progress3: _controller3.value,
                    progress4: _controller4.value,
                    progress5: _controller5.value,
                    isDarkMode: isDark,
                  ),
                  size: Size.infinite,
                );
              },
            ),
            // Blur overlay for glass effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                child: Container(color: Colors.transparent),
              ),
            ),
          ],
          // Content
          widget.child,
        ],
      ),
    );
  }
}

class _GradientOrbsPainter extends CustomPainter {
  final double progress1;
  final double progress2;
  final double progress3;
  final double progress4;
  final double progress5;
  final bool isDarkMode;

  _GradientOrbsPainter({
    required this.progress1,
    required this.progress2,
    required this.progress3,
    required this.progress4,
    required this.progress5,
    required this.isDarkMode,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (isDarkMode) {
      _paintDarkModeOrbs(canvas, size);
    } else {
      _paintLightModeOrbs(canvas, size);
    }
  }

  void _paintDarkModeOrbs(Canvas canvas, Size size) {
    // Pink/Magenta orb - top right area
    final orb1Center = Offset(
      size.width * (0.7 + 0.2 * math.sin(progress1 * math.pi * 2)),
      size.height * (0.15 + 0.1 * math.cos(progress1 * math.pi * 2)),
    );
    final orb1Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          PremiumColors.accent.withAlpha(180),
          PremiumColors.accent.withAlpha(60),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb1Center, radius: size.width * 0.4));
    canvas.drawCircle(orb1Center, size.width * 0.4, orb1Paint);

    // Purple orb - bottom left
    final orb2Center = Offset(
      size.width * (0.2 + 0.15 * math.cos(progress2 * math.pi * 2)),
      size.height * (0.75 + 0.1 * math.sin(progress2 * math.pi * 2)),
    );
    final orb2Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          PremiumColors.purple.withAlpha(150),
          PremiumColors.purple.withAlpha(40),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb2Center, radius: size.width * 0.35));
    canvas.drawCircle(orb2Center, size.width * 0.35, orb2Paint);

    // Orange orb - center moving
    final orb3Center = Offset(
      size.width * (0.5 + 0.2 * math.sin(progress3 * math.pi * 2 + 1)),
      size.height * (0.4 + 0.15 * math.cos(progress3 * math.pi * 2)),
    );
    final orb3Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          PremiumColors.orange.withAlpha(120),
          PremiumColors.orange.withAlpha(30),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb3Center, radius: size.width * 0.3));
    canvas.drawCircle(orb3Center, size.width * 0.3, orb3Paint);

    // Cyan/Teal orb - top left
    final orb4Center = Offset(
      size.width * (0.15 + 0.12 * math.sin(progress4 * math.pi * 2 + 0.5)),
      size.height * (0.25 + 0.08 * math.cos(progress4 * math.pi * 2)),
    );
    final orb4Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF00BCD4).withAlpha(140),
          const Color(0xFF00BCD4).withAlpha(40),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb4Center, radius: size.width * 0.28));
    canvas.drawCircle(orb4Center, size.width * 0.28, orb4Paint);

    // Green/Lime orb - bottom right
    final orb5Center = Offset(
      size.width * (0.8 + 0.1 * math.cos(progress5 * math.pi * 2 + 2)),
      size.height * (0.65 + 0.12 * math.sin(progress5 * math.pi * 2)),
    );
    final orb5Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF4CAF50).withAlpha(130),
          const Color(0xFF4CAF50).withAlpha(35),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb5Center, radius: size.width * 0.25));
    canvas.drawCircle(orb5Center, size.width * 0.25, orb5Paint);
  }

  void _paintLightModeOrbs(Canvas canvas, Size size) {
    // Crystal Blue orb - top right area
    final orb1Center = Offset(
      size.width * (0.75 + 0.15 * math.sin(progress1 * math.pi * 2)),
      size.height * (0.12 + 0.08 * math.cos(progress1 * math.pi * 2)),
    );
    final orb1Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          PremiumColors.blue.withAlpha(100),
          PremiumColors.crystalBlue.withAlpha(50),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb1Center, radius: size.width * 0.35));
    canvas.drawCircle(orb1Center, size.width * 0.35, orb1Paint);

    // Ice Blue orb - bottom left
    final orb2Center = Offset(
      size.width * (0.2 + 0.12 * math.cos(progress2 * math.pi * 2)),
      size.height * (0.72 + 0.1 * math.sin(progress2 * math.pi * 2)),
    );
    final orb2Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          PremiumColors.iceBlue.withAlpha(120),
          PremiumColors.crystalBlue.withAlpha(40),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb2Center, radius: size.width * 0.32));
    canvas.drawCircle(orb2Center, size.width * 0.32, orb2Paint);

    // White/Light orb - center moving
    final orb3Center = Offset(
      size.width * (0.5 + 0.18 * math.sin(progress3 * math.pi * 2 + 1)),
      size.height * (0.38 + 0.12 * math.cos(progress3 * math.pi * 2)),
    );
    final orb3Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFE3F2FD).withAlpha(150),
          const Color(0xFFBBDEFB).withAlpha(60),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb3Center, radius: size.width * 0.28));
    canvas.drawCircle(orb3Center, size.width * 0.28, orb3Paint);

    // Light Cyan orb - top left
    final orb4Center = Offset(
      size.width * (0.18 + 0.1 * math.sin(progress4 * math.pi * 2 + 0.5)),
      size.height * (0.22 + 0.06 * math.cos(progress4 * math.pi * 2)),
    );
    final orb4Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF80DEEA).withAlpha(100),
          const Color(0xFFB2EBF2).withAlpha(40),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb4Center, radius: size.width * 0.24));
    canvas.drawCircle(orb4Center, size.width * 0.24, orb4Paint);

    // Soft Blue orb - bottom right
    final orb5Center = Offset(
      size.width * (0.82 + 0.08 * math.cos(progress5 * math.pi * 2 + 2)),
      size.height * (0.62 + 0.1 * math.sin(progress5 * math.pi * 2)),
    );
    final orb5Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF64B5F6).withAlpha(90),
          const Color(0xFF90CAF9).withAlpha(35),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: orb5Center, radius: size.width * 0.22));
    canvas.drawCircle(orb5Center, size.width * 0.22, orb5Paint);
  }

  @override
  bool shouldRepaint(covariant _GradientOrbsPainter old) =>
      old.progress1 != progress1 || old.progress2 != progress2 || old.progress3 != progress3 ||
      old.progress4 != progress4 || old.progress5 != progress5 || old.isDarkMode != isDarkMode;
}

// ============================================================================
// GOLD SHIMMER TEXT
// ============================================================================

class GoldShimmerText extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const GoldShimmerText(
    this.text, {
    super.key,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          PremiumColors.gold,
          PremiumColors.goldShimmer,
          PremiumColors.gold,
        ],
      ).createShader(bounds),
      child: Text(
        text,
        style: (style ?? const TextStyle()).copyWith(color: Colors.white),
      ),
    ).animate(onPlay: (c) => c.repeat())
      .shimmer(duration: 2000.ms, color: PremiumColors.goldShimmer.withAlpha(50));
  }
}

// ============================================================================
// PREMIUM ICON BUTTON
// ============================================================================

class PremiumIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? color;

  const PremiumIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isDark ? PremiumColors.surfaceDark3 : const Color(0xFFF2F2F7),
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? Colors.white.withAlpha(10) : Colors.black.withAlpha(5),
          ),
        ),
        child: Icon(
          icon,
          color: color ?? (isDark ? Colors.white : Colors.black),
          size: size * 0.5,
        ),
      ),
    );
  }
}

// ============================================================================
// GLASS CONTAINER (with borderGradient support)
// ============================================================================

class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets? margin;
  final double borderRadius;
  final List<Color>? borderGradient;
  final double blur;
  final VoidCallback? onTap;

  const GlassContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.borderRadius = 16,
    this.borderGradient,
    this.blur = 10,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                color: isDark
                    ? Colors.white.withAlpha(15)
                    : Colors.white.withAlpha(200),
                border: borderGradient != null
                    ? Border.all(
                        color: borderGradient!.first.withAlpha(80),
                        width: 1.5,
                      )
                    : Border.all(
                        color: isDark
                            ? Colors.white.withAlpha(20)
                            : Colors.white.withAlpha(100),
                        width: 1,
                      ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// PREMIUM METRIC CARD
// ============================================================================

class PremiumMetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? accentColor;
  final String? subtitle;
  final VoidCallback? onTap;

  const PremiumMetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.accentColor,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = accentColor ?? PremiumColors.accent;

    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        padding: const EdgeInsets.all(14),
        borderGradient: [color.withAlpha(80), color.withAlpha(30)],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const Spacer(),
            Text(
              value,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: TextStyle(
                color: isDark ? PremiumColors.textSecondary : const Color(0xFF636366),
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PREMIUM ACHIEVEMENT CARD
// ============================================================================

class PremiumAchievementCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final bool unlocked;
  final int? xpReward;
  final String? progress;

  const PremiumAchievementCard({
    super.key,
    required this.title,
    required this.description,
    this.icon = Icons.emoji_events,
    required this.unlocked,
    this.xpReward,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = unlocked ? PremiumColors.gold : PremiumColors.textTertiary;

    return GlassContainer(
      padding: const EdgeInsets.all(16),
      borderGradient: unlocked ? [PremiumColors.gold.withAlpha(80), PremiumColors.gold.withAlpha(30)] : null,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: unlocked ? PremiumColors.gold.withAlpha(30) : (isDark ? PremiumColors.surfaceDark3 : const Color(0xFFF2F2F7)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              unlocked ? icon : Icons.lock,
              color: color,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: unlocked
                        ? (isDark ? Colors.white : Colors.black)
                        : PremiumColors.textSecondary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    color: isDark ? PremiumColors.textSecondary : const Color(0xFF636366),
                    fontSize: 13,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (progress != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    progress!,
                    style: TextStyle(
                      color: color,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (xpReward != null && unlocked)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: PremiumColors.gold.withAlpha(30),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '+$xpReward XP',
                style: const TextStyle(
                  color: PremiumColors.gold,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// GRADIENT BUTTON - Modern gradient CTA button
// ============================================================================

class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final List<Color>? gradientColors;
  final bool isLoading;
  final double height;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.gradientColors,
    this.isLoading = false,
    this.height = 52,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = widget.gradientColors ?? PremiumColors.gradientPrimary;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.isLoading ? null : widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          height: widget.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: colors,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: colors.first.withAlpha(80),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: widget.isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (widget.icon != null) ...[
                        const SizedBox(width: 8),
                        Icon(widget.icon, color: Colors.white, size: 20),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// EVENT CARD - Hero card with image background (like attached design)
// ============================================================================

class EventCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;
  final List<Color> gradientColors;
  final VoidCallback? onTap;
  final Widget? badge;
  final double height;

  const EventCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.imageUrl,
    this.gradientColors = const [Color(0xFF1A1A1A), Color(0xFF2D2D2D)],
    this.onTap,
    this.badge,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
        ),
        child: Stack(
          children: [
            // Background pattern
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: CustomPaint(
                  painter: _GridPatternPainter(),
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (badge != null) ...[
                    badge!,
                    const SizedBox(height: 12),
                  ],
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withAlpha(180),
                      fontSize: 14,
                    ),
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

class _GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withAlpha(8)
      ..strokeWidth = 1;

    const spacing = 30.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================================
// METRIC CARD - Stats display card
// ============================================================================

class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? accentColor;
  final String? subtitle;
  final VoidCallback? onTap;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.accentColor,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = accentColor ?? PremiumColors.accent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? PremiumColors.cardDark : PremiumColors.cardLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white.withAlpha(10)
                : Colors.black.withAlpha(5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const Spacer(),
            Text(
              value,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                color: isDark ? PremiumColors.textSecondary : const Color(0xFF636366),
                fontSize: 13,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// LIST TILE CARD - Modern list item
// ============================================================================

class ListTileCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color? iconColor;
  final VoidCallback? onTap;
  final Widget? trailing;

  const ListTileCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    this.iconColor,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = iconColor ?? PremiumColors.accent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? PremiumColors.cardDark : PremiumColors.cardLight,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        color: isDark ? PremiumColors.textSecondary : const Color(0xFF636366),
                        fontSize: 13,
                      ),
                    ),
                ],
              ),
            ),
            trailing ??
                Icon(
                  Icons.chevron_right,
                  color: isDark ? PremiumColors.textTertiary : const Color(0xFF8E8E93),
                ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// XP PROGRESS BAR
// ============================================================================

class XPProgressBar extends StatelessWidget {
  final int currentXP;
  final int maxXP;
  final int level;

  const XPProgressBar({
    super.key,
    required this.currentXP,
    required this.maxXP,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    final progress = maxXP > 0 ? (currentXP / maxXP).clamp(0.0, 1.0) : 0.0;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: PremiumColors.gradientPrimary),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'LVL $level',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '$currentXP / $maxXP XP',
                  style: TextStyle(
                    color: isDark ? PremiumColors.textSecondary : const Color(0xFF636366),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            Text(
              'Level ${level + 1}',
              style: TextStyle(
                color: isDark ? PremiumColors.textTertiary : const Color(0xFF8E8E93),
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: isDark ? PremiumColors.surfaceDark3 : const Color(0xFFE5E5EA),
            borderRadius: BorderRadius.circular(4),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    width: constraints.maxWidth * progress,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: PremiumColors.gradientPrimary),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// LEVEL BADGE
// ============================================================================

class LevelBadge extends StatelessWidget {
  final int level;
  final double size;

  const LevelBadge({
    super.key,
    required this.level,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: PremiumColors.gradientPrimary,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: PremiumColors.accent.withAlpha(80),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '$level',
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.4,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// ICON BUTTON
// ============================================================================

class IconButtonCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? color;

  const IconButtonCircle({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isDark ? PremiumColors.surfaceDark3 : const Color(0xFFF2F2F7),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: color ?? (isDark ? Colors.white : Colors.black),
          size: size * 0.5,
        ),
      ),
    );
  }
}

// ============================================================================
// ACHIEVEMENT CARD
// ============================================================================

class AchievementCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final bool unlocked;
  final int? xpReward;

  const AchievementCard({
    super.key,
    required this.title,
    required this.description,
    this.icon = Icons.emoji_events,
    required this.unlocked,
    this.xpReward,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = unlocked ? PremiumColors.gold : PremiumColors.textTertiary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? PremiumColors.cardDark : PremiumColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        border: unlocked
            ? Border.all(color: PremiumColors.gold.withAlpha(80), width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: unlocked ? PremiumColors.gold.withAlpha(30) : (isDark ? PremiumColors.surfaceDark3 : const Color(0xFFF2F2F7)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              unlocked ? icon : Icons.lock,
              color: color,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: unlocked
                        ? (isDark ? Colors.white : Colors.black)
                        : PremiumColors.textSecondary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    color: isDark ? PremiumColors.textSecondary : const Color(0xFF636366),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (xpReward != null && unlocked)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: PremiumColors.gold.withAlpha(30),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '+$xpReward XP',
                style: const TextStyle(
                  color: PremiumColors.gold,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// SCAN RING - Camera view overlay
// ============================================================================

class ScanRing extends StatefulWidget {
  final double size;
  final bool isScanning;
  final Color? color;

  const ScanRing({
    super.key,
    this.size = 250,
    this.isScanning = false,
    this.color,
  });

  @override
  State<ScanRing> createState() => _ScanRingState();
}

class _ScanRingState extends State<ScanRing> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ringColor = widget.color ?? PremiumColors.accent;
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _ScanRingPainter(
              progress: _controller.value,
              isScanning: widget.isScanning,
              color: ringColor,
            ),
          );
        },
      ),
    );
  }
}

class _ScanRingPainter extends CustomPainter {
  final double progress;
  final bool isScanning;
  final Color color;

  _ScanRingPainter({required this.progress, required this.isScanning, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Background ring
    final bgPaint = Paint()
      ..color = Colors.white.withAlpha(30)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius, bgPaint);

    // Animated ring
    final paint = Paint()
      ..shader = SweepGradient(
        startAngle: progress * 6.28,
        colors: [
          color.withAlpha(0),
          color,
          PremiumColors.blue,
          color.withAlpha(0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, paint);

    // Corner markers
    final markerPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    const markerLength = 30.0;
    const offset = 20.0;

    // Top-left
    canvas.drawLine(Offset(offset, offset), Offset(offset + markerLength, offset), markerPaint);
    canvas.drawLine(Offset(offset, offset), Offset(offset, offset + markerLength), markerPaint);

    // Top-right
    canvas.drawLine(Offset(size.width - offset, offset), Offset(size.width - offset - markerLength, offset), markerPaint);
    canvas.drawLine(Offset(size.width - offset, offset), Offset(size.width - offset, offset + markerLength), markerPaint);

    // Bottom-left
    canvas.drawLine(Offset(offset, size.height - offset), Offset(offset + markerLength, size.height - offset), markerPaint);
    canvas.drawLine(Offset(offset, size.height - offset), Offset(offset, size.height - offset - markerLength), markerPaint);

    // Bottom-right
    canvas.drawLine(Offset(size.width - offset, size.height - offset), Offset(size.width - offset - markerLength, size.height - offset), markerPaint);
    canvas.drawLine(Offset(size.width - offset, size.height - offset), Offset(size.width - offset, size.height - offset - markerLength), markerPaint);
  }

  @override
  bool shouldRepaint(covariant _ScanRingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isScanning != isScanning;
}

// ============================================================================
// SECTION HEADER
// ============================================================================

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionText!,
              style: const TextStyle(
                color: PremiumColors.accent,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}

// ============================================================================
// CHIP TAG
// ============================================================================

class ChipTag extends StatelessWidget {
  final String label;
  final Color? color;
  final IconData? icon;

  const ChipTag({
    super.key,
    required this.label,
    this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final tagColor = color ?? PremiumColors.accent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: tagColor.withAlpha(30),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: tagColor, size: 14),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: tagColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EMPTY STATE
// ============================================================================

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? PremiumColors.surfaceDark3 : const Color(0xFFF2F2F7),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: PremiumColors.textTertiary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: const TextStyle(
                  color: PremiumColors.textSecondary,
                  fontSize: 15,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: 24),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// GLOWING CIRCULAR PROGRESS
// ============================================================================

class GlowingCircularProgress extends StatelessWidget {
  final double value;
  final double size;
  final Color? color;
  final double strokeWidth;
  final Widget? child;

  const GlowingCircularProgress({
    super.key,
    required this.value,
    this.size = 100,
    this.color,
    this.strokeWidth = 8,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = color ?? PremiumColors.accent;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ring
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: 1,
              strokeWidth: strokeWidth,
              backgroundColor: Colors.white.withAlpha(20),
              valueColor: AlwaysStoppedAnimation(Colors.white.withAlpha(10)),
            ),
          ),
          // Progress ring with glow
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: progressColor.withAlpha(80),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: CircularProgressIndicator(
              value: value.clamp(0.0, 1.0),
              strokeWidth: strokeWidth,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation(progressColor),
              strokeCap: StrokeCap.round,
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}

// ============================================================================
// LOADING SHIMMER
// ============================================================================

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: isDark ? PremiumColors.surfaceDark3 : const Color(0xFFE5E5EA),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    ).animate(onPlay: (c) => c.repeat())
      .shimmer(
        duration: const Duration(milliseconds: 1500),
        color: isDark ? Colors.white.withAlpha(30) : Colors.white,
      );
  }
}
