import 'dart:async';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'low_score_screen.dart';
import 'card_details_screen.dart';

class ScoreScreen extends StatefulWidget {
  const ScoreScreen({super.key});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen>
    with TickerProviderStateMixin {
  final int _targetScore = Random().nextInt(551) + 300; // 300 - 850

  bool _step1Done = false;
  bool _step2Done = false;
  bool _step3Done = false;

  late final AnimationController _scoreCtrl;
  late final Animation<int> _scoreAnimation;

  // ── Border animation controllers ──────────────────────────────
  late final AnimationController _rotateCtrl; // infinite spin
  late final AnimationController _sweepCtrl; // arc fill
  late final Animation<double> _sweepAnimation; // 0.0 → 1.0

  // ── Pulsing Logo animation ─────────────────────────────────────
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulseScale;

  bool _scoreRevealed = false;

  @override
  void initState() {
    super.initState();

    _scoreCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _scoreAnimation = IntTween(
      begin: 0,
      end: _targetScore,
    ).animate(CurvedAnimation(parent: _scoreCtrl, curve: Curves.easeOutQuart));

    // Spinning rotation (runs while predicting)
    _rotateCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    // Arc sweep that fills from 0 → full circle during score reveal
    _sweepCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _sweepAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _sweepCtrl, curve: Curves.easeOutCubic),
    );

    // Pulse animation for logo
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _pulseScale = Tween<double>(
      begin: 0.9,
      end: 1.15,
    ).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    // Removed messy Timers. Logic is entirely handled in _startSequence() now.
    _startSequence();
  }

  Future<void> _startSequence() async {
    // 1. Initial pause for dramatic effect
    await Future.delayed(const Duration(milliseconds: 600));

    // 2. Step 1: Analysing
    if (!mounted) return;
    setState(() => _step1Done = true);
    HapticFeedback.lightImpact();

    // 3. Step 2: Applying criteria
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _step2Done = true);
    HapticFeedback.lightImpact();

    // 4. Step 3: Finalizing
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      _step3Done = true;
      _scoreRevealed = true; // Reveal instantly with the final tick
    });
    
    // Stop spinning, trigger sweep fill and number counter instantly
    _rotateCtrl.stop();
    _sweepCtrl.forward();
    _scoreCtrl.forward();
    HapticFeedback.heavyImpact();
  }

  @override
  void dispose() {
    _scoreCtrl.dispose();
    _rotateCtrl.dispose();
    _sweepCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  Widget _buildStepItem(String title, bool isDone) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: isDone ? const Color(0xFF1CB191) : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDone
                    ? const Color(0xFF1CB191)
                    : const Color(0xFFE0E0E0),
                width: 1.5,
              ),
            ),
            child: isDone
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : const Center(
                    child: SizedBox(
                      width: 8,
                      height: 8,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        color: Color(0xFFCCCCCC),
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: GoogleFonts.inter(
              color: isDone ? Colors.black : const Color(0xFF999999),
              fontSize: 13,
              fontWeight: isDone ? FontWeight.w500 : FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    final double circleSize = size.width * 0.58;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        extendBody: true,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          forceMaterialTransparency: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF333333), size: 24),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Score Prediction',
            style: GoogleFonts.inter(
              color: const Color(0xFF333333),
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          centerTitle: true,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
        body: Stack(
          children: [
            // ── Full-Screen Immersive Background ──────────────────
            Positioned.fill(
              child: Image.asset(
                'assets/images/arch_bg.jpeg',
                fit: BoxFit.cover,
              ),
            ),

            // ── Score Circle with Animated Border ─────────────────
            Align(
              alignment: const Alignment(0, -0.25),
              child: SizedBox(
                width: circleSize + 16,
                height: circleSize + 16,
                child: AnimatedBuilder(
                  animation: Listenable.merge([_rotateCtrl, _sweepAnimation]),
                  builder: (context, child) {
                    return CustomPaint(
                      painter: _ScoreBorderPainter(
                        rotationFraction: _rotateCtrl.value,
                        sweepFraction: _sweepAnimation.value,
                        isRevealed: _scoreRevealed,
                        isAnimating: _step3Done,
                      ),
                      child: child,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: circleSize,
                      height: circleSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(15),
                            blurRadius: 30,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Pulsing CRED logo while predicting
                            AnimatedOpacity(
                              duration: const Duration(milliseconds: 400),
                              opacity: _step3Done ? 0.0 : 1.0,
                              child: AnimatedBuilder(
                                animation: _pulseCtrl,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: _pulseScale.value,
                                    child: child,
                                  );
                                },
                                child: Image.asset(
                                  'assets/images/cblack.png',
                                  width: 48,
                                  height: 48,
                                ),
                              ),
                            ),

                            // Score Number counting up
                            AnimatedOpacity(
                              duration: const Duration(milliseconds: 400),
                              opacity: _step3Done ? 1.0 : 0.0,
                              child: AnimatedBuilder(
                                animation: _scoreAnimation,
                                builder: (context, child) {
                                  return Text(
                                    _scoreAnimation.value.toString(),
                                    style: GoogleFonts.outfit(
                                      color: Colors.black,
                                      fontSize: 78,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -1.5,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── Glassy Bottom Checklist ──────────────────────────
            Positioned(
              bottom: 40 + bottomPadding,
              left: 20,
              right: 20,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(200),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(5),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Heading → Inter Bold
                        Text(
                          'CHECKING ELIGIBILITY',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFBBBBBB),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildStepItem(
                          'analysing your credit profile',
                          _step1Done,
                        ),
                        _buildStepItem(
                          'applying eligibility criteria',
                          _step2Done,
                        ),
                        _buildStepItem(
                          'finalizing your membership status',
                          _step3Done,
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOutCubic,
                          child: _scoreRevealed
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 24),
                                  child: AnimatedOpacity(
                                    opacity: _scoreRevealed ? 1.0 : 0.0,
                                    duration: const Duration(milliseconds: 600),
                                    child: SizedBox(
                                      width: double.infinity,
                                      height: 56,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          if (_targetScore >= 700) {
                                            Navigator.push(context, MaterialPageRoute(builder: (_) => const CardDetailsScreen()));
                                          } else {
                                            Navigator.push(context, MaterialPageRoute(builder: (_) => const LowScoreScreen()));
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.black,
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                        ),
                                        child: Text(
                                          'Continue  →',
                                          style: GoogleFonts.inter(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox(width: double.infinity),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Custom Painter for the animated gradient border ──────────────────────────

class _ScoreBorderPainter extends CustomPainter {
  final double rotationFraction; // 0.0 → 1.0, loops
  final double sweepFraction; // 0.0 → 1.0, fills arc after reveal
  final bool isRevealed;
  final bool isAnimating;

  _ScoreBorderPainter({
    required this.rotationFraction,
    required this.sweepFraction,
    required this.isRevealed,
    required this.isAnimating,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (!isAnimating) return; // don't draw until prediction starts

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 4;
    const strokeWidth = 4.5;
    final rect = Rect.fromCircle(center: center, radius: radius);

    if (!isRevealed) {
      // ── Spinning phase: rotating conic gradient arc ────────────
      final double startAngle =
          (rotationFraction * 2 * pi) - (pi / 2); // rotate from top
      const double sweepAngle = pi * 1.4; // ~252° visible arc

      // Build a sweep gradient shader rotated with the animation
      final shader = SweepGradient(
        startAngle: startAngle,
        endAngle: startAngle + sweepAngle,
        colors: const [
          Color(0xFFFF6B00), // orange
          Color(0xFFFFB300), // amber
          Color(0xFF00C96B), // green
          Color(0x0000C96B), // fade-out tail
        ],
        stops: const [0.0, 0.35, 0.75, 1.0],
        tileMode: TileMode.clamp,
      ).createShader(rect);

      final paint = Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);

      // Glowing orange dot at the head of the arc
      final headAngle = startAngle;
      final headX = center.dx + radius * cos(headAngle);
      final headY = center.dy + radius * sin(headAngle);
      final glowPaint = Paint()
        ..color = const Color(0xFFFF6B00).withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawCircle(Offset(headX, headY), 5, glowPaint);
      canvas.drawCircle(
        Offset(headX, headY),
        3.5,
        Paint()..color = const Color(0xFFFF6B00),
      );
    } else {
      // ── Revealed phase: full green ring fills in ───────────────
      final double currentSweep = sweepFraction * 2 * pi;

      final shader = SweepGradient(
        startAngle: -pi / 2,
        endAngle: -pi / 2 + 2 * pi,
        colors: const [
          Color(0xFFFF6B00), // orange start
          Color(0xFF00C96B), // green mid
          Color(0xFF1CB191), // teal end
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(rect);

      final paint = Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, -pi / 2, currentSweep, false, paint);

      // Outer glow ring
      if (sweepFraction > 0.1) {
        final glowPaint = Paint()
          ..color = const Color(
            0xFF00C96B,
          ).withValues(alpha: 0.18 * sweepFraction)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth + 8
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
        canvas.drawArc(rect, -pi / 2, currentSweep, false, glowPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_ScoreBorderPainter oldDelegate) =>
      oldDelegate.rotationFraction != rotationFraction ||
      oldDelegate.sweepFraction != sweepFraction ||
      oldDelegate.isRevealed != isRevealed ||
      oldDelegate.isAnimating != isAnimating;
}
