import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'upi_setup_screen.dart';

class LowScoreScreen extends StatelessWidget {
  const LowScoreScreen({super.key});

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
        extendBody: true,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24, width: 1.0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Help',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            // Faint Grid Background
            Positioned.fill(
              child: CustomPaint(painter: GridBackgroundPainter()),
            ),
            
            // Content
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 64.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 48),
                    _buildHeroSection(context),
                    
                    const SizedBox(height: 64),
                    Container(height: 1, color: Colors.white10),
                    const SizedBox(height: 48),
                    
                    _buildFeaturesSection(),
                    
                    const SizedBox(height: 48),
                    Container(height: 1, color: Colors.white10),
                    
                    _buildTrustSection(),
                    
                    Container(height: 1, color: Colors.white10),
                    const SizedBox(height: 48),
                    
                    _buildFooterSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.playfairDisplay(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w700,
                height: 1.25,
                letterSpacing: 0.5,
              ),
              children: const [
                TextSpan(text: 'hey Om, check your\ncredit score '),
                TextSpan(
                  text: 'today.',
                  style: TextStyle(color: Color(0xFFD6E35C)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'refresh your credit score to see if you\nhave become a member',
            style: GoogleFonts.inter(
              color: const Color(0xFF888888),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 40),
          // ── Action Buttons ──
          Row(
            children: [
              // Refresh Button
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFF151515),
                  border: Border.all(color: const Color(0xFFD6E35C), width: 1.5),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33D6E35C),
                      offset: Offset(4, 4),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: Text(
                  'Refresh score',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              // Start with UPI Button
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const UpiSetupScreen()));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: Colors.white24, width: 1.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Start with UPI',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'join 11 million+ CRED members.',
            style: GoogleFonts.inter(
              color: const Color(0xFF666666),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'get what you deserve,\nand more.',
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'the most rewarding credit card\nexperience awaits you.',
            style: GoogleFonts.inter(
              color: const Color(0xFF888888),
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: _buildGradientCard('win cashback\nand rewards'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildGradientCard('never miss a\ndue date'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGradientCard(String title) {
    return AspectRatio(
      aspectRatio: 0.85,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(4),
          gradient: const RadialGradient(
            center: Alignment.topLeft,
            radius: 1.5,
            colors: [Color(0xFF2A2A2A), Color(0xFF141414)],
          ),
          border: Border.all(color: Colors.white.withAlpha(10), width: 1),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.playfairDisplay(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrustSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '11 million+ members pay on CRED\nevery month',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            '100% secure transactions',
            style: GoogleFonts.inter(
              color: const Color(0xFF888888),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          // Network Badges (Dark Mode adaptation)
          Row(
            children: [
              _buildDarkBadge(
                child: Text(
                  'Diners Club',
                  style: GoogleFonts.inter(fontSize: 6, fontWeight: FontWeight.w700, color: const Color(0xFF004B8D)),
                ),
              ),
              const SizedBox(width: 6),
              _buildDarkBadge(
                color: const Color(0xFF002663),
                child: Text(
                  'AMEX',
                  style: GoogleFonts.inter(fontSize: 7, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.5),
                ),
              ),
              const SizedBox(width: 6),
              _buildDarkBadge(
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
              _buildDarkBadge(
                child: Text(
                  'VISA',
                  style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w900, color: const Color(0xFF1A1F71), fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(width: 6),
              _buildDarkBadge(
                child: Text(
                  'RuPay',
                  style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.w800, color: const Color(0xFFE26139), fontStyle: FontStyle.italic),
                ),
              ),
              const Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.verified_user_rounded,
                    size: 16,
                    color: Color(0xFF2AAA5E),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'PCI DSS',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF2AAA5E),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDarkBadge({Widget? child, Color color = Colors.white}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }

  Widget _buildFooterSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'got questions?',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'being curious is a valuable skill. you will find your answers\nhere.',
            style: GoogleFonts.inter(
              color: const Color(0xFF888888),
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: const BoxDecoration(color: Colors.white),
            child: Text(
              'Read FAQs',
              style: GoogleFonts.inter(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GridBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = const Color(0xFF1A1A1A)
      ..strokeWidth = 1.0;
      
    double spacing = 60.0;
    
    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
