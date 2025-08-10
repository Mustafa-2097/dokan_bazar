import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class MyTextStyle {
  static TextStyle textStyle30WhiteW600 = GoogleFonts.poppins(
    color: Colors.white,
    fontSize: 30,
    fontWeight: FontWeight.w600,
  );
  static TextStyle textStyle15WhiteW400 = GoogleFonts.inter(
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );

  static TextStyle textStyle25blackW500 = GoogleFonts.poppins(
    color: AppColors.black,
    fontSize: 25,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );
  static TextStyle textStyle18blackW400 = GoogleFonts.inter(
    color: AppColors.black,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );
  static TextStyle textStyle14blackW400 = GoogleFonts.inter(
    color: AppColors.secondaryBlack,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );


}