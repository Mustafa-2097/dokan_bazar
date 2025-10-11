import 'package:dokan_bazar/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';
import '../core/constants/app_text.dart';
import '../core/constants/app_text_styles.dart';

class PhoneInputScreen extends StatefulWidget {
  const PhoneInputScreen({super.key});
  @override
  State<PhoneInputScreen> createState() => _PhoneInputScreenState();
}

class _PhoneInputScreenState extends State<PhoneInputScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppText.enterNum, style: MyTextStyle.textStyle25blackW500,),
            const SizedBox(height: 20),
            Text(AppText.num, style: MyTextStyle.textStyle14blackW400,),
            const SizedBox(height: 8),
            Row(
              children: [
                // Flag
                Container(
                  height: 15,
                  width: 20,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(ImagePath.bdFlag),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(AppText.numCode, style: MyTextStyle.textStyle18blackW400,),
                const SizedBox(width: 8),
                // Number Input
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: "1XXXXXXXXX",
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                //onTap: () => debugPrint("Number entered: ${_controller.text}"),
                onTap: () => Navigator.pushReplacementNamed(context, '/home'),
                child: Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_forward_ios, color: AppColors.white,),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
