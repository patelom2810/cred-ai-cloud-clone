import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dashboard_screen.dart';

class UpiSetupScreen extends StatefulWidget {
  const UpiSetupScreen({super.key});

  @override
  State<UpiSetupScreen> createState() => _UpiSetupScreenState();
}

class _UpiSetupScreenState extends State<UpiSetupScreen> {
  final _upiCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _upiFocus = FocusNode();
  
  String? _selectedBank;

  final List<Map<String, dynamic>> _banks = [
    {'name': 'HDFC Bank', 'color': const Color(0xFF004C8F)},
    {'name': 'SBI', 'color': const Color(0xFF1760A8)},
    {'name': 'ICICI Bank', 'color': const Color(0xFFF05A28)},
    {'name': 'Axis Bank', 'color': const Color(0xFF97144D)},
    {'name': 'Kotak', 'color': const Color(0xFFED1C24)},
    {'name': 'PNB', 'color': const Color(0xFF9E1F63)},
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _upiFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _upiCtrl.dispose();
    _phoneCtrl.dispose();
    _upiFocus.dispose();
    super.dispose();
  }

  void _verifyUpi() {
    if (_upiCtrl.text.isNotEmpty && _phoneCtrl.text.isNotEmpty && _selectedBank != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    } else {
      HapticFeedback.lightImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please complete all fields to continue',
            style: GoogleFonts.inter(color: Colors.black),
          ),
          backgroundColor: const Color(0xFFD6E35C),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Color(0xFF0F0F0F),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF0F0F0F),
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'UPI Setup',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'link your bank\naccount directly.',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'enter your UPI ID and mobile number to unlock your dashboard securely.',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF888888),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 48),

                // ── UPI ID Field ──
                _buildInputLabel('UPI ID'),
                const SizedBox(height: 8),
                _buildTextField(
                  controller: _upiCtrl,
                  focusNode: _upiFocus,
                  hint: 'e.g. username@okhdfc',
                  keyboardType: TextInputType.emailAddress,
                ),

                const SizedBox(height: 32),

                // ── Mobile Number Field ──
                _buildInputLabel('MOBILE NUMBER'),
                const SizedBox(height: 8),
                _buildTextField(
                  controller: _phoneCtrl,
                  hint: '10-digit number',
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  formatters: [FilteringTextInputFormatter.digitsOnly],
                ),

                const SizedBox(height: 48),
                
                // ── Bank Selection ──
                Text(
                  'select your bank',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 2.2,
                  ),
                  itemCount: _banks.length,
                  itemBuilder: (context, index) {
                    final bank = _banks[index];
                    final isSelected = _selectedBank == bank['name'];
                    
                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedBank = bank['name']);
                        HapticFeedback.selectionClick();
                        // Dismiss keyboard when choosing bank
                        FocusScope.of(context).unfocus();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF222222) : const Color(0xFF151515),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? const Color(0xFFD6E35C) : Colors.white10,
                            width: isSelected ? 1.5 : 1.0,
                          ),
                          boxShadow: isSelected
                              ? [
                                  const BoxShadow(
                                    color: Color(0x22D6E35C),
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  )
                                ]
                              : [],
                        ),
                        child: Center(
                          child: Text(
                            bank['name'],
                            style: GoogleFonts.inter(
                              color: isSelected ? Colors.white : const Color(0xFF999999),
                              fontSize: 14,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        
        // ── Floating Action Button ──
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: FloatingActionButton.extended(
            onPressed: _verifyUpi,
            backgroundColor: const Color(0xFFD6E35C),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
            extendedPadding: const EdgeInsets.symmetric(horizontal: 24),
            label: Row(
              children: [
                Text(
                  'Link Account',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 20),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }

  Widget _buildInputLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        color: const Color(0xFFBBBBBB),
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    FocusNode? focusNode,
    required String hint,
    required TextInputType keyboardType,
    int? maxLength,
    List<TextInputFormatter>? formatters,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10, width: 1),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        maxLength: maxLength,
        inputFormatters: formatters,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(color: Colors.white24, fontSize: 16),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          counterText: '',
        ),
      ),
    );
  }
}
