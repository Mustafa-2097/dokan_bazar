import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';

class CustomSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged; // callback
  const CustomSearchBar({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.bgGrey,
          borderRadius: BorderRadius.circular(15),
        ),
        child: TextField(
          onChanged: onChanged, //
          style: MyTextStyle.textStyle14blackW400,
          decoration: InputDecoration(
            hintText: AppText.search,
            hintStyle: MyTextStyle.textStyle14blackW400,
            prefixIcon: const Icon(Icons.search, color: AppColors.secondaryBlack, size: 26),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}
