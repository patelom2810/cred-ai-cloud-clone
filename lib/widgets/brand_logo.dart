import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BrandLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const BrandLogo({
    super.key,
    this.size = 32,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // The black circular icon container
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ],
          ),
          alignment: Alignment.center,
          child: Image.asset(
            'assets/images/cwhite.png',
            width: size * 0.55,
            height: size * 0.55,
            fit: BoxFit.contain,
            // Assuming cwhite.png is the logo silhouette, ensure it's white
            errorBuilder: (context, error, stackTrace) => Icon(
              Icons.credit_card_rounded,
              color: Colors.white,
              size: size * 0.5,
            ),
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 8),
          Text(
            'CRED',
            style: GoogleFonts.inter(
              color: Colors.black,
              fontSize: size * 0.35,
              fontWeight: FontWeight.w900,
              letterSpacing: 4.0,
            ),
          ),
        ],
      ],
    );
  }
}
