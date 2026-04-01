import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dob_screen.dart';

class PanScreen extends StatefulWidget {
  const PanScreen({super.key});

  @override
  State<PanScreen> createState() => _PanScreenState();
}

class _PanScreenState extends State<PanScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _panCtrl = TextEditingController();
  final FocusNode _panFocus = FocusNode();
  bool _hasError = false;
  String _errorMsg = '';

  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  final RegExp _panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');

  @override
  void initState() {
    super.initState();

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

    _panCtrl.addListener(() {
      final text = _panCtrl.text.toUpperCase();
      if (text.isEmpty) {
        setState(() { _hasError = false; _errorMsg = ''; });
        return;
      }

      bool isValidSoFar = true;
      for (int i = 0; i < text.length; i++) {
        if (i < 5) {
          if (!RegExp(r'[A-Z]').hasMatch(text[i])) isValidSoFar = false;
        } else if (i < 9) {
          if (!RegExp(r'[0-9]').hasMatch(text[i])) isValidSoFar = false;
        } else if (i == 9) {
          if (!RegExp(r'[A-Z]').hasMatch(text[i])) isValidSoFar = false;
        }
      }

      setState(() {
        if (!isValidSoFar) {
          _hasError = true;
          _errorMsg = 'Invalid PAN format';
        } else if (text.length == 10 && !_panRegex.hasMatch(text)) {
          _hasError = true;
          _errorMsg = 'Invalid PAN format';
        } else {
          _hasError = false;
          _errorMsg = '';
        }
      });
    });
  }

  @override
  void dispose() {
    _panCtrl.dispose();
    _panFocus.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  void _onProceed() {
    final pan = _panCtrl.text.trim().toUpperCase();

    if (pan.isEmpty) {
      setState(() { _hasError = true; _errorMsg = 'Please enter your PAN card number'; });
      return;
    }

    if (!_panRegex.hasMatch(pan)) {
      setState(() { _hasError = true; _errorMsg = 'Invalid PAN format (e.g., ABCDE1234F)'; });
      return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) => const DobScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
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
          // ── Back Button Header ──────────────────────────────────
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
                  'PAN Details',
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

          Positioned(
            top: 0, left: 0, right: 0,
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

          Positioned(
            top: size.height * 0.33, left: 0, right: 0,
            height: size.height * 0.23,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: isKeyboardOpen ? 0.0 : 1.0,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xF2FFFFFF), Colors.white],
                  ),
                ),
              ),
            ),
          ),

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
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      GestureDetector(
                        onTap: () => _panFocus.requestFocus(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F4F4),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _hasError ? Colors.red.shade300 : Colors.transparent,
                              width: 1.2,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Label → Inter Light
                              Text(
                                'YOUR PAN NUMBER',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF999999),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Input → Playfair Display (alphanumeric)
                              TextField(
                                controller: _panCtrl,
                                focusNode: _panFocus,
                                keyboardType: TextInputType.text,
                                textCapitalization: TextCapitalization.characters,
                                textAlign: TextAlign.center,
                                maxLength: 10,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                                  UpperCaseTextFormatter(),
                                ],
                                style: GoogleFonts.playfairDisplay(
                                  color: Colors.black,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 3.0,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'ABCDE1234F',
                                  hintStyle: GoogleFonts.playfairDisplay(
                                    color: const Color(0x33000000),
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 3.0,
                                  ),
                                  counterText: '',
                                  border: InputBorder.none,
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
                          padding: const EdgeInsets.only(top: 8, left: 4),
                          child: Text(
                            _errorMsg,
                            style: GoogleFonts.inter(
                              color: Colors.red.shade400,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),

                      const SizedBox(height: 24),

                      // UI text → Inter regular
                      Text(
                        'additional information helps us fetch accurate credit reports',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF999999),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Button → Inter Medium
                      SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _onProceed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            'Proceed',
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

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
