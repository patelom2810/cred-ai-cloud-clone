import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dashboard_screen.dart';

class CardDetailsScreen extends StatefulWidget {
  const CardDetailsScreen({super.key});

  @override
  State<CardDetailsScreen> createState() => _CardDetailsScreenState();
}

class _CardDetailsScreenState extends State<CardDetailsScreen> {
  final _cardCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _csvCtrl = TextEditingController();

  final _cardFocus = FocusNode();
  final _nameFocus = FocusNode();
  final _expiryFocus = FocusNode();
  final _csvFocus = FocusNode();

  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _cardFocus.requestFocus();
    });

    void clearError() {
      if (_hasError) setState(() => _hasError = false);
    }
    _cardCtrl.addListener(clearError);
    _nameCtrl.addListener(clearError);
    _expiryCtrl.addListener(clearError);
    _csvCtrl.addListener(clearError);
  }

  @override
  void dispose() {
    _cardCtrl.dispose();
    _nameCtrl.dispose();
    _expiryCtrl.dispose();
    _csvCtrl.dispose();
    
    _cardFocus.dispose();
    _nameFocus.dispose();
    _expiryFocus.dispose();
    _csvFocus.dispose();
    super.dispose();
  }

  void _verifyCard() {
    final cardText = _cardCtrl.text.replaceAll(' ', '');
    final nameText = _nameCtrl.text.trim();
    final expiryText = _expiryCtrl.text.replaceAll('/', '');
    final csvText = _csvCtrl.text;

    if (cardText.length == 16 && nameText.isNotEmpty && expiryText.length == 4 && csvText.length >= 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    } else {
      setState(() => _hasError = true);
      HapticFeedback.lightImpact();
    }
  }

  Widget _buildFieldBox({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int? maxLen,
    List<TextInputFormatter>? formatters,
    bool isNumeric = true,
  }) {
    return GestureDetector(
      onTap: () => focusNode.requestFocus(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F4F4),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hasError && controller.text.isEmpty ? Colors.red.shade300 : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                color: const Color(0xFF999999),
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: keyboardType,
              maxLength: maxLen,
              inputFormatters: formatters,
              textCapitalization: isNumeric ? TextCapitalization.none : TextCapitalization.characters,
              style: isNumeric
                  ? GoogleFonts.playfairDisplay(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.0,
                    )
                  : GoogleFonts.inter( // Use standard font for Name field
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                    ),
              decoration: InputDecoration(
                isDense: true,
                counterText: '',
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: hint,
                hintStyle: GoogleFonts.inter(
                  color: Colors.black26,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          forceMaterialTransparency: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Top Progress / Header ──
                Text(
                  'we need a little more\ninformation.',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'enter your credit card details to \nunlock your dashboard.',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 48),

                // ── Form Fields ──
                _buildFieldBox(
                  label: 'CREDIT CARD NUMBER',
                  controller: _cardCtrl,
                  focusNode: _cardFocus,
                  hint: 'xxxx xxxx xxxx xxxx',
                  keyboardType: TextInputType.number,
                  maxLen: 19,
                  formatters: [FilteringTextInputFormatter.digitsOnly, CardNumberFormatter()],
                ),
                const SizedBox(height: 16),
                
                _buildFieldBox(
                  label: 'NAME ON CARD',
                  controller: _nameCtrl,
                  focusNode: _nameFocus,
                  hint: 'JOHN DOE',
                  keyboardType: TextInputType.name,
                  isNumeric: false,
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: _buildFieldBox(
                        label: 'EXPIRY',
                        controller: _expiryCtrl,
                        focusNode: _expiryFocus,
                        hint: 'MM/YY',
                        keyboardType: TextInputType.number,
                        maxLen: 5,
                        formatters: [FilteringTextInputFormatter.digitsOnly, ExpiryDateFormatter()],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 3,
                      child: _buildFieldBox(
                        label: 'CSV',
                        controller: _csvCtrl,
                        focusNode: _csvFocus,
                        hint: '***',
                        keyboardType: TextInputType.number,
                        maxLen: 4,
                        formatters: [FilteringTextInputFormatter.digitsOnly],
                      ),
                    ),
                  ],
                ),
                
                if (_hasError) ...[
                  const SizedBox(height: 24),
                  Center(
                    child: Text(
                      'Please complete all fields to verify',
                      style: GoogleFonts.inter(
                        color: Colors.red.shade400,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // ── Persistent Bottom Button ──
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(24, 0, 24, MediaQuery.of(context).padding.bottom + 20),
          child: SizedBox(
            height: 56,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _verifyCard,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Unlock Dashboard',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Formatter for Card Number (Space every 4 digits) ──
class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.selection.baseOffset == 0) return newValue;

    String enteredData = newValue.text;
    StringBuffer buffer = StringBuffer();
    for (int i = 0; i < enteredData.length; i++) {
      buffer.write(enteredData[i]);
      if ((i + 1) % 4 == 0 && (i + 1) != enteredData.length) {
        buffer.write(' ');
      }
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.toString().length),
    );
  }
}

// ── Formatter for Expiry Date (MM/YY) ──
class ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.selection.baseOffset == 0) return newValue;
    
    String enteredData = newValue.text.replaceAll('/', '');
    if (enteredData.length > 4) {
      enteredData = enteredData.substring(0, 4);
    }
    
    StringBuffer buffer = StringBuffer();
    for (int i = 0; i < enteredData.length; i++) {
      buffer.write(enteredData[i]);
      if (i == 1 && enteredData.length > 2) {
        buffer.write('/');
      }
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.toString().length),
    );
  }
}
