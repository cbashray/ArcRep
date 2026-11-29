import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart' show AppTheme;

// ════════════════════════════════════════════════════════════════════════════
// VOLT BEAST — energy widgets & motion primitives
// ════════════════════════════════════════════════════════════════════════════

/// Counts up from 0 (or the previous value) to [value] with an ease-out curve.
class AnimatedCount extends StatelessWidget {
  final double value;
  final TextStyle style;
  final int decimals;
  final String prefix;
  final String suffix;
  final Duration duration;

  /// Optional custom formatter; overrides [decimals]/[prefix]/[suffix].
  final String Function(double v)? format;

  const AnimatedCount({
    super.key,
    required this.value,
    required this.style,
    this.decimals = 0,
    this.prefix = '',
    this.suffix = '',
    this.duration = const Duration(milliseconds: 1100),
    this.format,
  });

  @override
  Widget build(BuildContext context) {
    final safe = value.isFinite ? value : 0.0;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: safe),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => Text(
        format?.call(v) ?? '$prefix${v.toStringAsFixed(decimals)}$suffix',
        style: style,
      ),
    );
  }
}

/// Animated glow behind [child] — swells in with an energetic pulse and settles
/// at full intensity so it draws the eye without draining battery or blocking
/// `pumpAndSettle` in widget tests.
class PulseGlow extends StatelessWidget {
  final Widget child;
  final Color color;
  final double maxBlur;
  final BorderRadius borderRadius;
  final bool enabled;

  const PulseGlow({
    super.key,
    required this.child,
    this.color = AppTheme.volt,
    this.maxBlur = 28,
    this.borderRadius = const BorderRadius.all(Radius.circular(AppTheme.radiusMd)),
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutBack,
      child: child,
      builder: (context, t, child) {
        final clamped = t.clamp(0.0, 1.25);
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: (0.14 + 0.28 * clamped).clamp(0.0, 1.0)),
                blurRadius: maxBlur * (0.45 + 0.55 * clamped),
                spreadRadius: -2 + 2.5 * clamped,
              ),
            ],
          ),
          child: child,
        );
      },
    );
  }
}

/// Bold animated progress ring with a volt→ember sweep and a glowing tip.
class EnergyRing extends StatelessWidget {
  final double progress; // 0..1 (values > 1 are clamped visually)
  final double size;
  final double stroke;
  final Widget? center;
  final Gradient gradient;
  final Color? trackColor;

  const EnergyRing({
    super.key,
    required this.progress,
    this.size = 140,
    this.stroke = 14,
    this.center,
    this.gradient = const SweepGradient(
      colors: [AppTheme.voltDeep, AppTheme.volt, Color(0xFFE4FF3A), AppTheme.ember],
    ),
    this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    final p = progress.isFinite ? progress.clamp(0.0, 1.0) : 0.0;
    final track = trackColor ?? Theme.of(context).colorScheme.surfaceContainerHigh;
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: p),
        duration: const Duration(milliseconds: 1300),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => CustomPaint(
          painter: _EnergyRingPainter(v, stroke, gradient, track),
          child: Center(child: center),
        ),
      ),
    );
  }
}

class _EnergyRingPainter extends CustomPainter {
  final double progress;
  final double stroke;
  final Gradient gradient;
  final Color track;

  _EnergyRingPainter(this.progress, this.stroke, this.gradient, this.track);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2 + 4);
    const start = -math.pi / 2;

    canvas.drawArc(
      arcRect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..color = track
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    if (progress <= 0) return;

    final sweep = math.pi * 2 * progress;
    final shader = gradient.createShader(arcRect);
    // Glow layer
    canvas.drawArc(
      arcRect,
      start,
      sweep,
      false,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    // Solid arc
    canvas.drawArc(
      arcRect,
      start,
      sweep,
      false,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
    // Bright tip
    final r = arcRect.width / 2;
    final tip = Offset(
      arcRect.center.dx + r * math.cos(start + sweep),
      arcRect.center.dy + r * math.sin(start + sweep),
    );
    canvas.drawCircle(tip, stroke * 0.32, Paint()..color = Colors.white.withValues(alpha: 0.9));
  }

  @override
  bool shouldRepaint(_EnergyRingPainter old) =>
      old.progress != progress || old.track != track || old.stroke != stroke;
}

/// Text painted with a gradient (e.g. "BEAST MODE").
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;
  final TextAlign? textAlign;

  const GradientText(
    this.text, {
    super.key,
    required this.style,
    this.gradient = AppTheme.voltGradient,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(Offset.zero & bounds.size),
      child: Text(text, style: style, textAlign: textAlign),
    );
  }
}

/// Big, punchy primary CTA: volt gradient, glow, press-scale, ALL-CAPS label.
class VoltButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final Gradient gradient;
  final Color foreground;
  final bool pulse;
  final double height;
  final bool expand;

  const VoltButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.gradient = AppTheme.voltGradient,
    this.foreground = AppTheme.darkBackground,
    this.pulse = false,
    this.height = 56,
    this.expand = true,
  });

  /// Fire-gradient variant for intense actions (start workout, finish, PR).
  const VoltButton.fire({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.pulse = false,
    this.height = 56,
    this.expand = true,
  })  : gradient = AppTheme.fireGradient,
        foreground = Colors.white;

  @override
  State<VoltButton> createState() => _VoltButtonState();
}

class _VoltButtonState extends State<VoltButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final glowColor = widget.gradient.colors[widget.gradient.colors.length ~/ 2];
    final radius = BorderRadius.circular(AppTheme.radiusMd);

    Widget button = AnimatedScale(
      scale: _down ? 0.96 : 1.0,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      child: Opacity(
        opacity: enabled ? 1 : 0.45,
        child: Container(
          height: widget.height,
          width: widget.expand ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: radius,
            boxShadow: widget.pulse ? null : AppTheme.glow(glowColor, strength: 0.35),
          ),
          child: Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: widget.foreground, size: 22),
                const SizedBox(width: 10),
              ],
              Flexible(
                child: Text(
                  widget.label, // Bebas Neue renders as caps natively
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.bebasNeue(
                    fontSize: 22,
                    letterSpacing: 2.0,
                    color: widget.foreground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.pulse && enabled) {
      button = PulseGlow(color: glowColor, borderRadius: radius, child: button);
    }

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => setState(() => _down = true) : null,
        onTapUp: enabled ? (_) => setState(() => _down = false) : null,
        onTapCancel: enabled ? () => setState(() => _down = false) : null,
        onTap: widget.onPressed,
        child: button,
      ),
    );
  }
}

/// Slides + fades its child in, optionally staggered by [index].
class EnergyEntrance extends StatelessWidget {
  final Widget child;
  final int index;
  final double offsetY;

  const EnergyEntrance({super.key, required this.child, this.index = 0, this.offsetY = 18});

  @override
  Widget build(BuildContext context) {
    final duration = Duration(milliseconds: 420 + index * 70);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, (1 - t) * offsetY), child: child),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// MOTIVATION
// ════════════════════════════════════════════════════════════════════════════

class Motivation {
  Motivation._();

  static const List<String> quotes = [
    'No excuses. Just results.',
    'Discipline beats motivation.',
    'Your only limit is you.',
    'Sweat now. Shine later.',
    'Stronger than yesterday.',
    'Earn your rest.',
    'Pain is temporary. Pride is forever.',
    'Show up. Lift heavy. Repeat.',
    'The weight won\'t lift itself.',
    'Be the beast you were built to be.',
    'Small reps. Big results.',
    'Champions train when no one\'s watching.',
  ];

  /// Stable quote for the current day.
  static String ofTheDay([DateTime? now]) {
    final d = now ?? DateTime.now();
    final dayOfYear = d.difference(DateTime(d.year)).inDays;
    return quotes[dayOfYear % quotes.length];
  }

  /// Time-of-day battle cry for greetings.
  static String battleCry([DateTime? now]) {
    final h = (now ?? DateTime.now()).hour;
    if (h < 5) return 'Night grind';
    if (h < 12) return 'Rise & grind';
    if (h < 17) return 'Keep pushing';
    if (h < 21) return 'Evening session';
    return 'Night grind';
  }
}

// ════════════════════════════════════════════════════════════════════════════
// CELEBRATION BURST — confetti-style particle explosion for PRs / wins
// ════════════════════════════════════════════════════════════════════════════

/// Plays a one-shot particle burst over [child] when first built.
class CelebrationBurst extends StatefulWidget {
  final Widget child;
  final bool play;
  final int particles;

  const CelebrationBurst({super.key, required this.child, this.play = true, this.particles = 70});

  @override
  State<CelebrationBurst> createState() => _CelebrationBurstState();
}

class _CelebrationBurstState extends State<CelebrationBurst> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );
  late final List<_Particle> _particles;

  static const _colors = [
    AppTheme.volt,
    AppTheme.blaze,
    AppTheme.ember,
    AppTheme.pulse,
    AppTheme.surge,
    Colors.white,
  ];

  @override
  void initState() {
    super.initState();
    final rnd = math.Random();
    _particles = List.generate(widget.particles, (i) {
      final angle = -math.pi / 2 + (rnd.nextDouble() - 0.5) * math.pi * 1.4;
      final speed = 0.55 + rnd.nextDouble() * 0.75;
      return _Particle(
        dx: math.cos(angle) * speed,
        dy: math.sin(angle) * speed,
        color: _colors[i % _colors.length],
        size: 4 + rnd.nextDouble() * 6,
        spin: (rnd.nextDouble() - 0.5) * 12,
        isRect: rnd.nextBool(),
      );
    });
    if (widget.play) _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => _c.value == 0 || _c.isCompleted
                  ? const SizedBox.shrink()
                  : CustomPaint(painter: _BurstPainter(_particles, _c.value)),
            ),
          ),
        ),
      ],
    );
  }
}

class _Particle {
  final double dx, dy, size, spin;
  final Color color;
  final bool isRect;
  const _Particle({
    required this.dx,
    required this.dy,
    required this.color,
    required this.size,
    required this.spin,
    required this.isRect,
  });
}

class _BurstPainter extends CustomPainter {
  final List<_Particle> particles;
  final double t;
  _BurstPainter(this.particles, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 0.28);
    final travel = size.shortestSide * 0.9;
    final ease = Curves.easeOutCubic.transform(t);
    final gravity = 0.9 * t * t;
    final fade = (1 - t).clamp(0.0, 1.0);

    for (final p in particles) {
      final pos = origin + Offset(p.dx * travel * ease, (p.dy * ease + gravity) * travel);
      final paint = Paint()..color = p.color.withValues(alpha: fade);
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(p.spin * t);
      if (p.isRect) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.5),
            const Radius.circular(1),
          ),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, p.size / 2.4, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_BurstPainter old) => old.t != t;
}
