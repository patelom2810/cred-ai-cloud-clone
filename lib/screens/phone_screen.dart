import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'otp_screen.dart';

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _phoneCtrl = TextEditingController();
  final FocusNode _phoneFocus = FocusNode();
  bool _hasError = false;
  bool _consentChecked = false;

  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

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

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _slide = Tween<Offset>(begin: const Offset(0, 0.10), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) _ctrl.forward();
    });

    _phoneCtrl.addListener(() {
      if (_hasError) setState(() => _hasError = false);
    });
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _phoneFocus.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  void _onSubmit() {
    final phone = _phoneCtrl.text.trim();
    if (phone.length != 10) {
      setState(() => _hasError = true);
      return;
    }
    if (!_consentChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please accept the terms to continue.',
            style: GoogleFonts.inter(fontSize: 13),
          ),
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) =>
            OtpScreen(phoneNumber: phone),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // ── Hero image ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.56,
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

          // ── Gradient: image → white ──
          Positioned(
            top: size.height * 0.33,
            left: 0,
            right: 0,
            height: size.height * 0.23,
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
                      Color(0xF2FFFFFF),
                      Colors.white,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Bottom form container ──
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(15),
                        blurRadius: 20,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.fromLTRB(20, 24, 20, bottomPadding + 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ── Number input box ──
                      GestureDetector(
                        onTap: () => _phoneFocus.requestFocus(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F4F4),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _hasError
                                  ? Colors.red.shade300
                                  : Colors.transparent,
                              width: 1.2,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Label → Inter Light
                              Text(
                                'YOUR MOBILE NUMBER',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF999999),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 2.0,
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Input field — numbers → Playfair Display
                              TextField(
                                controller: _phoneCtrl,
                                focusNode: _phoneFocus,
                                keyboardType: TextInputType.phone,
                                textAlign: TextAlign.center,
                                maxLength: 10,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                style: GoogleFonts.playfairDisplay(
                                  color: Colors.black,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 4.0,
                                  height: 1.2,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Enter number',
                                  hintStyle: GoogleFonts.inter(
                                    color: Colors.black.withAlpha(60),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 0.5,
                                  ),
                                  counterText: '',
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (_hasError)
                        Padding(
                          padding: const EdgeInsets.only(top: 6, left: 4),
                          child: Text(
                            'Please enter a valid 10-digit number',
                            style: GoogleFonts.inter(
                              color: Colors.red.shade400,
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // ── Consent row ──
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () => setState(() => _consentChecked = !_consentChecked),
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: _consentChecked ? Colors.black : Colors.transparent,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: _consentChecked ? Colors.black : const Color(0xFFCCCCCC),
                                  width: 1.5,
                                ),
                              ),
                              child: _consentChecked 
                                ? const Icon(Icons.check, color: Colors.white, size: 14)
                                : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            // Label text → Inter Light
                            child: Text.rich(
                              TextSpan(
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF999999),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w300,
                                  height: 1.4,
                                ),
                                children: const [
                                  TextSpan(text: 'I agree to the '),
                                  TextSpan(
                                    text: 'Terms & Conditions',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ── Submit button → Inter Medium ──
                      SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _onSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Get OTP',
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // UI text → Inter regular
                      Center(
                        child: Text(
                          'We\'ll send a one-time password to verify your number',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: const Color(0xFFBBBBBB),
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 28),

                      // ── Trust & Security Stripe ──
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // PCI DSS
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.verified_user_rounded,
                                  size: 14,
                                  color: Color(0xFF555555),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'PCI DSS',
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: const Color(0xFF555555),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 8),
                            // Divider
                            Container(width: 1, height: 12, color: const Color(0xFFDDDDDD)),
                            const SizedBox(width: 8),
                            // Encryption
                            Text(
                              '256-bit encryption',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF777777),
                              ),
                            ),
                            const SizedBox(width: 16),
                            
                            // Network Badges
                            _buildNetworkBadge(
                              child: Text(
                                'Diners Club',
                                style: GoogleFonts.inter(fontSize: 6, fontWeight: FontWeight.w700, color: const Color(0xFF004B8D)),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _buildNetworkBadge(
                              color: const Color(0xFF002663),
                              child: Text(
                                'AMEX',
                                style: GoogleFonts.inter(fontSize: 7, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.5),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _buildNetworkBadge(
                              child: SizedBox(
                                width: 18,
                                height: 11,
                                child: Stack(
                                  children: [
                                    Positioned(
                                        left: 0,
                                        child: Container(width: 11, height: 11, decoration: const BoxDecoration(color: Color(0xFFEB001B), shape: BoxShape.circle))),
                                    Positioned(
                                        right: 0,
                                        child: Container(width: 11, height: 11, decoration: BoxDecoration(color: const Color(0xFFF79E1B).withValues(alpha: 0.9), shape: BoxShape.circle))),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _buildNetworkBadge(
                              child: Text(
                                'VISA',
                                style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w900, color: const Color(0xFF1A1F71), fontStyle: FontStyle.italic),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _buildNetworkBadge(
                              child: Text(
                                'RuPay',
                                style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.w800, color: const Color(0xFFE26139), fontStyle: FontStyle.italic),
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
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkBadge({Widget? child, Color color = Colors.white}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFEAEAEA), width: 1),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
