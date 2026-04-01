import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pan_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen>
    with TickerProviderStateMixin {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  late final AnimationController _formCtrl;
  late final Animation<double> _formFade;
  late final Animation<Offset> _formSlide;

  late final AnimationController _toastCtrl;
  late final Animation<Offset> _toastSlide;
  bool _showToast = false;

  final String _correctOtp = "1234";
  int _resendTimer = 3;
  Timer? _countdownTimer;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
      ),
    );

    _formCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _formFade = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _formCtrl, curve: Curves.easeIn));
    _formSlide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _formCtrl, curve: Curves.easeOutCubic));

    _toastCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _toastSlide = Tween<Offset>(
      begin: const Offset(1.5, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _toastCtrl, curve: Curves.easeOutCubic));

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) _formCtrl.forward();
    });

    Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _showToast = true);
        _toastCtrl.forward();
      }
    });

    _startCountdown();

    for (var ctrl in _controllers) {
      ctrl.addListener(_checkButtonState);
    }
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() => _resendTimer--);
      } else {
        _countdownTimer?.cancel();
      }
    });
  }

  void _checkButtonState() {
    bool allFilled = _controllers.every((c) => c.text.isNotEmpty);
    if (allFilled != _isButtonEnabled) {
      setState(() => _isButtonEnabled = allFilled);
    }
  }

  @override
  void dispose() {
    for (var ctrl in _controllers) { ctrl.dispose(); }
    for (var node in _focusNodes) { node.dispose(); }
    _formCtrl.dispose();
    _toastCtrl.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _onVerify() {
    if (!_isButtonEnabled) return;

    String otp = _controllers.map((c) => c.text).join();
    if (otp == _correctOtp) {
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (context, animation, secondaryAnimation) =>
              const PanScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid OTP. Please try 1234.',
            style: GoogleFonts.inter(fontSize: 13),
          ),
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 72,
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      child: Center(
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          // Numbers → Playfair Display
          style: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
          decoration: InputDecoration(
            counterText: '',
            hintText: '·',
            hintStyle: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w300,
              color: Colors.black.withAlpha(50),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              if (index < 3) {
                _focusNodes[index + 1].requestFocus();
              } else {
                _focusNodes[index].unfocus();
              }
            } else if (value.isEmpty && index > 0) {
              _focusNodes[index - 1].requestFocus();
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // ── Hero Background ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.52,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: isKeyboardOpen ? 0.0 : 1.0,
              child: Image.asset(
                'assets/images/welcom.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          // ── Gradient overlay ──
          Positioned(
            top: size.height * 0.32,
            left: 0,
            right: 0,
            height: size.height * 0.22,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: isKeyboardOpen ? 0.0 : 1.0,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color(0xF5FFFFFF),
                      Colors.white,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Back Button Header ─────────────────────────────────
          Positioned(
            top: topPadding + 2,
            left: 4,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.keyboard_arrow_left_rounded,
                    color: Color(0xFF333333),
                    size: 32,
                  ),
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(width: 4),
                Text(
                  'Verify OTP',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF666666),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),

          // ── Glassy Toast ──
          if (_showToast)
            Positioned(
              top: topPadding + 20,
              right: 20,
              child: SlideTransition(
                position: _toastSlide,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      width: 300,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(180),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.black.withAlpha(20),
                          width: 1.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(10),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.sms_rounded, color: Colors.black87, size: 28),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Heading → Inter Bold
                                Text(
                                  'CRED OTP',
                                  style: GoogleFonts.inter(
                                    color: Colors.black,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                // UI text with number → Playfair Display
                                Text.rich(
                                  TextSpan(
                                    style: GoogleFonts.inter(
                                      color: Colors.black87,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    children: [
                                      const TextSpan(text: 'Your code is '),
                                      TextSpan(
                                        text: _correctOtp,
                                        style: GoogleFonts.playfairDisplay(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // ── Bottom Panel ──
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: FadeTransition(
              opacity: _formFade,
              child: SlideTransition(
                position: _formSlide,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(15),
                        blurRadius: 24,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.fromLTRB(20, 32, 20, bottomPadding + 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Heading → Inter Bold
                      Text(
                        'ENTER OTP TO VERIFY',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // UI text with number → mixed fonts
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text.rich(
                            TextSpan(
                              style: GoogleFonts.inter(
                                color: const Color(0xFF888888),
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                const TextSpan(text: 'OTP sent to +91 '),
                                TextSpan(
                                  text: widget.phoneNumber,
                                  style: GoogleFonts.playfairDisplay(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(Icons.edit, size: 14, color: Colors.orange.shade300),
                        ],
                      ),
                      const SizedBox(height: 28),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(4, (i) => _buildOtpBox(i)),
                      ),

                      const SizedBox(height: 24),

                      // Label → Inter Light
                      Text(
                        'Fetching OTP...',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFBBBBBB),
                          fontSize: 11,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Timer text — number in Playfair, rest in Inter
                      Text.rich(
                        TextSpan(
                          style: GoogleFonts.inter(
                            color: const Color(0xFF555555),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                          children: _resendTimer > 0
                              ? [
                                  const TextSpan(text: 'Resend OTP in '),
                                  TextSpan(
                                    text: '$_resendTimer',
                                    style: GoogleFonts.playfairDisplay(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const TextSpan(text: ' seconds'),
                                ]
                              : [
                                  TextSpan(
                                    text: 'Resend OTP now',
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  )
                                ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Button → Inter Medium
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _isButtonEnabled ? _onVerify : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isButtonEnabled
                                ? Colors.black
                                : const Color(0xFFC4C4C4),
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: const Color(0xFFC4C4C4),
                            disabledForegroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            'Verify OTP',
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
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
        ],
      ),
    );
  }
}
