import "dart:math";
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedWavesBackground extends StatefulWidget {
  final Widget child;
  const AnimatedWavesBackground({super.key, required this.child});
  @override
  State<AnimatedWavesBackground> createState() => _AnimatedWavesBackgroundState();
}

class _AnimatedWavesBackgroundState extends State<AnimatedWavesBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final waveColors = isDark
        ? [const Color(0xFFD4AF37).withOpacity(0.55), const Color(0xFFFFD700).withOpacity(0.35)]
        : [const Color(0xFF1565C0).withOpacity(0.45), const Color(0xFF90CAF9).withOpacity(0.35)];
    final bgColor = isDark ? Colors.black : Colors.white;
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return CustomPaint(
          painter: _WavePainter(progress: _controller.value, colors: waveColors, background: bgColor),
          child: Container(child: widget.child),
        );
      },
    );
  }
}

class _WavePainter extends CustomPainter {
  final double progress;
  final List<Color> colors;
  final Color background;
  _WavePainter({required this.progress, required this.colors, required this.background});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint..color = background);
    for (int i = 0; i < colors.length; i++) {
      final path = Path();
      final amplitude = 16 + (i * 6);
      final waveLength = size.width / (1.2 + i * 0.2);
      path.moveTo(0, size.height);
      for (double x = 0; x <= size.width; x += 1) {
        final y = size.height * 0.55 +
            amplitude *
                sin((x / waveLength * 2 * 3.1416) + (progress * 2 * 3.1416) + i * 0.8);
        path.lineTo(x, y);
      }
      path.lineTo(size.width, size.height);
      path.close();
      paint.color = colors[i];
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) => oldDelegate.progress != progress;
}

class GlowText extends StatelessWidget {
  final String text;
  final TextStyle style;
  const GlowText(this.text, {super.key, required this.style});
  @override
  Widget build(BuildContext context) {
    return Text(text, style: style).animate().shimmer(duration: 1200.ms);
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const PrimaryButton({super.key, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(label.toUpperCase(), style: const TextStyle(letterSpacing: 1.2, fontWeight: FontWeight.bold)),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms);
  }
}

class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const MetricCard({super.key, required this.title, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surfaceVariant.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.primary.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.primary),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
            Text(value, style: Theme.of(context).textTheme.headlineSmall),
          ]),
        ],
      ),
    );
  }
}

class BadgeTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool unlocked;
  const BadgeTile({super.key, required this.title, required this.subtitle, required this.unlocked});
  @override
  Widget build(BuildContext context) {
    final color = unlocked ? Theme.of(context).colorScheme.primary : Colors.grey;
    return ListTile(
      leading: Icon(unlocked ? Icons.emoji_events : Icons.lock, color: color),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.chevron_right, color: color),
    );
  }
}
