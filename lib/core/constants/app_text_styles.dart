import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class MyTextStyle {
  MyTextStyle._();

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
  );
  static TextStyle textStyle18blackW400 = GoogleFonts.inter(
    color: AppColors.black,
    fontSize: 18,
    fontWeight: FontWeight.w400,
  );
  static TextStyle textStyle18blackW600 = GoogleFonts.inter(
    color: AppColors.black,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  /// for item name and user name responsiveness
  static TextStyle textStyle18black(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return GoogleFonts.inter(
      color: AppColors.black,
      fontSize: 18 * (screenWidth / 410),
      fontWeight: FontWeight.w600,
    );
  }
  static TextStyle textStyle18blackW500 = GoogleFonts.inter(
    color: AppColors.secondaryBlack,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );
  static TextStyle textStyle20blackW500 = GoogleFonts.aclonica(
    color: AppColors.black,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );
  static TextStyle textStyle14blackW400 = GoogleFonts.inter(
    color: AppColors.secondaryGrey,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );
  static TextStyle textStyle12blackW400 = GoogleFonts.inter(
    color: AppColors.secondaryGrey,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );
  static TextStyle textStyle14blackW800 = GoogleFonts.inter(
    color: AppColors.black,
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );
  static TextStyle textStyle14greenW500(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return GoogleFonts.inter(
      color: AppColors.primaryGreen,
      fontSize: 14 * (screenWidth / 400),
      fontWeight: FontWeight.w500,
    );
  }

}