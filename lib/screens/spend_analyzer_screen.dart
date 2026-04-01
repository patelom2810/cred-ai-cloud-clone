import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpendAnalyzerScreen extends StatelessWidget {
  const SpendAnalyzerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Smart spend analyser',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),
              
              // Tabs
              Row(
                children: [
                  _buildTab('Week', false),
                  const SizedBox(width: 8),
                  _buildTab('Month', true),
                  const SizedBox(width: 8),
                  _buildTab('Quarter', false),
                ],
              ),
              const SizedBox(height: 24),
              
              // Total Spend
              Text(
                '₹38,240',
                style: GoogleFonts.inter(
                  color: const Color(0xFFF0D597), // Pale yellow
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Total spends • March 2026 • across 2 cards',
                style: GoogleFonts.inter(
                  color: const Color(0xFF888888),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 24),
              
              // Progress Bars
              _buildProgressRow('Food & dining', '₹12,800', '33%', const Color(0xFFEF5350), 0.33),
              const SizedBox(height: 16),
              _buildProgressRow('Shopping', '₹9,600', '25%', const Color(0xFF42A5F5), 0.25),
              const SizedBox(height: 16),
              _buildProgressRow('Travel', '₹7,400', '19%', const Color(0xFFFFCA28), 0.19),
              const SizedBox(height: 16),
              _buildProgressRow('Utilities', '₹4,840', '13%', const Color(0xFF66BB6A), 0.13),
              const SizedBox(height: 16),
              _buildProgressRow('Others', '₹3,600', '10%', const Color(0xFFBDBDBD), 0.10),
              
              const SizedBox(height: 32),
              
              // Insights Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1C12), // Dark olive green/brown
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF352F1A), width: 1),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E2813),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(Icons.arrow_upward, color: Color(0xFFF0D597), size: 16),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: GoogleFonts.inter(
                            color: const Color(0xFFDDDDDD),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                          ),
                          children: [
                            const TextSpan(text: 'Your '),
                            TextSpan(
                              text: 'food spending is up 28%',
                              style: GoogleFonts.inter(
                                color: const Color(0xFFF0D597),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const TextSpan(text: ' vs last month. You\'ve spent ₹3,200 on Swiggy alone — consider redeeming coins for a discount.'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 36),
              
              // Top Transactions Title
              Text(
                'TOP TRANSACTIONS',
                style: GoogleFonts.inter(
                  color: const Color(0xFF666666),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              
              // Transaction List
              _buildTransactionItem(Icons.flight_takeoff, 'IndiGo Airlines', 'Mar 18 · Travel', '-₹6,200'),
              _buildTransactionItem(Icons.shopping_bag, 'Amazon', 'Mar 14 · Shopping', '-₹4,899'),
              _buildTransactionItem(Icons.local_pizza, 'Swiggy', 'Mar 22 · Food', '-₹3,200'),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String title, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF222222) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? const Color(0xFF333333) : const Color(0xFF1A1A1A),
        ),
      ),
      child: Text(
        title,
        style: GoogleFonts.inter(
          color: isSelected ? Colors.white : const Color(0xFF555555),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildProgressRow(String label, String amount, String percent, Color color, double fraction) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 8, height: 8,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: GoogleFonts.inter(color: const Color(0xFFDDDDDD), fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  amount,
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                ),
                Text(
                  ' · $percent',
                  style: GoogleFonts.inter(color: const Color(0xFF888888), fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            )
          ],
        ),
        const SizedBox(height: 8),
        // Progress Bar Line
        Row(
          children: [
            Expanded(
              flex: (fraction * 100).toInt(),
              child: Container(height: 3, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
            ),
            Expanded(
              flex: ((1 - fraction) * 100).toInt(),
              child: Container(height: 3, decoration: BoxDecoration(color: const Color(0xFF222222), borderRadius: BorderRadius.circular(2))),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildTransactionItem(IconData icon, String title, String subtitle, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white70, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(color: const Color(0xFF777777), fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.inter(
              color: const Color(0xFFFF8A80), // Light red
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
