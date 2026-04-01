import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'qr_scan_screen.dart';
import 'spend_analyzer_screen.dart';
import 'ai_credit_coach_screen.dart';
import '../widgets/brand_logo.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Color(0xFF0F0F0F),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white, // CRED App light theme base
        body: Stack(
          children: [
            // ── MAIN VERTICAL SCROLL CONTENT ──
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 120), // Padding for Bottom Nav
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTopHeader(),
                    const SizedBox(height: 24),
                    _buildSectionHeader('SPEND ANALYZER'),
                    _buildSpendAnalyzerCard(),
                    const SizedBox(height: 24),
                    _buildAiCoachBanner(),
                    const SizedBox(height: 32),
                    _buildSectionHeader('MONEY MATTERS'),
                    _buildMoneyMattersChips(),
                    const SizedBox(height: 40),
                    _buildSectionHeader('FOR YOU'),
                    _buildForYouGrid(),
                    const SizedBox(height: 48),
                    _buildExploreHeader(),
                    _buildExploreGrid(),
                  ],
                ),
              ),
            ),
            
            // ── CUSTOM BOTTOM NAVIGATION BAR ──
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildBottomNav(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: Brand Logo and Name
          const BrandLogo(size: 40),


          // Center: Daily Reward Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0xFFEADBCE), width: 1.5), // Pale gold border
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎁', style: TextStyle(fontSize: 14)), // Placeholder for 3D chest icon
                const SizedBox(width: 8),
                Text(
                  'daily reward is live',
                  style: GoogleFonts.inter(
                    color: Colors.black87,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Right: Notification Bell
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: Colors.black87, size: 28),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              Positioned(
                right: -4,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Color(0xFFEE4E3B), shape: BoxShape.circle), // Red dot
                  child: Text(
                    '3',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
      child: Text(
        title,
        style: GoogleFonts.inter(
          color: const Color(0xFF8B8E92),
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 2.0,
        ),
      ),
    );
  }

  Widget _buildAiCoachBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AiCreditCoachScreen()),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1A1531), Color(0xFF0F0F13)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF2D264D), width: 1),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7B51FF).withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF7B51FF).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.psychology_rounded, color: Color(0xFF9E84FF), size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI Credit Coach',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Personalized tips to boost your score',
                      style: GoogleFonts.inter(
                        color: Colors.white54,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpendAnalyzerCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF101010), // Very dark background
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF222222), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹38,240',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFF0D597), // Pale yellow
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Total spends • March',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF888888),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SpendAnalyzerScreen()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'view details >',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 32),
            // Mini Bar Chart
            _buildBarGraph(),
          ],
        ),
      ),
    );
  }

  Widget _buildBarGraph() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildBar('M', 0.4),
        _buildBar('T', 0.6),
        _buildBar('W', 0.3),
        _buildBar('T', 0.8),
        _buildBar('F', 0.5),
        _buildBar('S', 0.9),
        _buildBar('S', 1.0, isToday: true),
      ],
    );
  }

  Widget _buildBar(String day, double heightFraction, {bool isToday = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 30,
          height: 100 * heightFraction,
          decoration: BoxDecoration(
            color: isToday ? const Color(0xFFF0D597) : const Color(0xFF2C2C2C),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          day,
          style: GoogleFonts.inter(
            color: isToday ? Colors.white : const Color(0xFF777777),
            fontSize: 12,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildMoneyMattersChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          children: [
            _buildMatterChip(icon: Icons.account_balance_wallet_outlined, title: 'wallet', action: 'setup now >'),
            const SizedBox(width: 12),
            _buildMatterChip(icon: Icons.bar_chart_rounded, title: 'money', action: 'access now >'),
            const SizedBox(width: 12),
            _buildMatterChip(
              icon: Icons.psychology_outlined,
              title: 'coach',
              action: 'view report >',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AiCreditCoachScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatterChip({required IconData icon, required String title, required String action, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: Colors.black87),
          const SizedBox(width: 8),
          Text(title, style: GoogleFonts.inter(color: Colors.black, fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(width: 6),
          Text(action, style: GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    ));
  }

  Widget _buildForYouGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCircleIcon(Icons.person_search_outlined, 'pay\ncontacts'),
          _buildCircleIcon(Icons.receipt_long_outlined, 'bills &\nrecharges'),
          _buildCircleIcon(Icons.menu_book_outlined, 'education\nfees'),
          _buildEmojiCircleIcon('🎁', 'rewards'), // Emulating 3D chest icon
        ],
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, String label) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade100, width: 1),
              boxShadow: [
                BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 15, offset: const Offset(0, 4)),
              ],
            ),
            child: Icon(icon, size: 28, color: Colors.black87),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.black87,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildEmojiCircleIcon(String emoji, String label) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade100, width: 1),
              boxShadow: [
                BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 15, offset: const Offset(0, 4)),
              ],
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 28)), // 3D box stand-in
          ),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.black87,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildExploreHeader() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'EXPLORE CRED',
            style: GoogleFonts.inter(
              color: const Color(0xFF8B8E92),
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.0,
            ),
          ),
          Text(
            'view all >',
            style: GoogleFonts.inter(
              color: const Color(0xFF8B8E92),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExploreGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Wrap(
        spacing: 12,
        runSpacing: 16,
        children: [
          _buildExploreChip('🎀', 'refer'),
          _buildExploreChip('🛍️', 'shop'),
          _buildScoreChip(), // Custom one for CIBIL score
          _buildExploreChip('💸', 'money'),
        ],
      ),
    );
  }

  Widget _buildExploreChip(String emoji, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(title, style: GoogleFonts.inter(color: Colors.black, fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
  
  Widget _buildScoreChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Simulated Speedometer icon
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(color: Color(0xFFE5F8ED), shape: BoxShape.circle),
            child: const Icon(Icons.speed_rounded, color: Color(0xFF2AAA5E), size: 16),
          ),
          const SizedBox(width: 8),
          Text('CIBIL score', style: GoogleFonts.inter(color: Colors.black, fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  // ── Custom Bottom Nav Implementation ──
  Widget _buildBottomNav(BuildContext context) {
    final pb = MediaQuery.of(context).padding.bottom;
    
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        // Solid black background for nav bar
        Container(
          height: 60 + pb,
          padding: EdgeInsets.only(bottom: pb),
          decoration: BoxDecoration(
            color: const Color(0xFF0C0C0C),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(30),
                blurRadius: 20,
                offset: const Offset(0, -10),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildNavItem('HOME', Icons.home_filled, isActive: true),
              _buildNavItem('CARDS', Icons.credit_card_rounded),
              const SizedBox(width: 80), // Hollow space for UPI button
              _buildNavItem('REWARDS', Icons.star_border_rounded),
              _buildNavItem('MORE', Icons.grid_view_rounded),
            ],
          ),
        ),
        
        // Giant glowing UPI Button floating above
        Positioned(
          bottom: pb + 10,
          child: _buildGiantUpiButton(context),
        ),
      ],
    );
  }

  Widget _buildNavItem(String label, IconData icon, {bool isActive = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 26, color: isActive ? Colors.white : const Color(0xFF666666)),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            color: isActive ? Colors.white : const Color(0xFF666666),
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildGiantUpiButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const QrScanScreen()),
        );
      },
      child: Container(
        width: 76,
        height: 76,
        decoration: BoxDecoration(
          color: const Color(0xFF161616),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Colors.white12, // The legendary CRED glow
              blurRadius: 24,
              spreadRadius: 8,
            ),
            BoxShadow(
              color: Colors.black54,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.qr_code_scanner_rounded, // QR Code scan icon
          color: Colors.white,
          size: 36,
        ),
      ),
    );
  }
}
