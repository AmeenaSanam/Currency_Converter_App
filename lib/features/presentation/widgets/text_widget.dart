import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class CustomHeadText extends StatelessWidget {
  final String text;
  const CustomHeadText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w600,
        fontSize: 24,
      ),
    );
  }
}

class CustomAppBarHeading extends StatelessWidget {
  final String text;
  const CustomAppBarHeading({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
    );
  }
}
