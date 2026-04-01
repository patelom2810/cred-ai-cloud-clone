import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'score_screen.dart';

class DobScreen extends StatefulWidget {
  const DobScreen({super.key});

  @override
  State<DobScreen> createState() => _DobScreenState();
}

class _DobScreenState extends State<DobScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _dobCtrl = TextEditingController();
  final FocusNode _dobFocus = FocusNode();
  bool _hasError = false;
  String _errorMsg = '';

  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.10),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) _ctrl.forward();
    });

    _dobCtrl.addListener(() {
      if (_hasError) {
        setState(() {
          _hasError = false;
          _errorMsg = '';
        });
      }
    });
  }

  @override
  void dispose() {
    _dobCtrl.dispose();
    _dobFocus.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  void _onProceed() {
    final dob = _dobCtrl.text;
    if (dob.length < 10) {
      setState(() {
        _hasError = true;
        _errorMsg = 'Please enter a valid date (DD/MM/YYYY)';
      });
      return;
    }

    try {
      final parts = dob.split('/');
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final date = DateTime(year, month, day);
      if (date.year != year || date.month != month || date.day != day) {
        throw Exception();
      }

      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (context, animation, secondaryAnimation) =>
              const ScoreScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMsg = 'Invalid date format';
      });
    }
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
                  'Date of Birth',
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
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.56,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: isKeyboardOpen ? 0.0 : 1.0,
              child: Image.asset(
                'assets/images/car.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),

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
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  padding: EdgeInsets.fromLTRB(20, 32, 20, bottomPadding + 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 24,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F4F4),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _hasError
                                ? Colors.red.shade200
                                : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            // Label → Inter Light
                            Text(
                              'DATE OF BIRTH',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF999999),
                                fontSize: 11,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Number input → Playfair Display
                            TextField(
                              controller: _dobCtrl,
                              focusNode: _dobFocus,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.playfairDisplay(
                                color: Colors.black,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                              ),
                              inputFormatters: [
                                _DateInputFormatter(),
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: InputDecoration(
                                hintText: 'DD/MM/YYYY',
                                hintStyle: GoogleFonts.playfairDisplay(
                                  color: const Color(0x33000000),
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.5,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ),

                      if (_hasError)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            _errorMsg,
                            style: GoogleFonts.inter(
                              color: Colors.red.shade400,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // UI text → Inter regular
                      Text(
                        'additional information helps us fetch accurate\ncredit reports',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF999999),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Button → Inter Medium
                      SizedBox(
                        width: double.infinity,
                        height: 58,
                        child: ElevatedButton(
                          onPressed: _onProceed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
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

class _DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.length < oldValue.text.length) return newValue;

    var text = newValue.text;
    if (text.length == 2 || text.length == 5) {
      return TextEditingValue(
        text: '$text/',
        selection: TextSelection.collapsed(offset: text.length + 1),
      );
    }
    return newValue;
  }
}
