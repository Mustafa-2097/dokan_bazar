import 'package:dokan_bazar/core/utils/app_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../constants/app_text.dart';
import '../../../constants/app_text_styles.dart';
import '../../common/custom_button.dart';

class CheckoutBottomSheet extends StatelessWidget {
  final double totalPrice;
  const CheckoutBottomSheet({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.all(20),
      height: screenHeight * 0.7,
      child: Column(
        children: [
          /// Header row for Checkout, Cross
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Checkout", style: MyTextStyle.textStyle20blackW500),
              IconButton(
                icon: Icon(Icons.close, color: Colors.black,),
                onPressed: () => Navigator.pop(context),
              )
            ],
          ),
          const SizedBox(height: 20),
          Divider(),

          /// Delivery Option
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Delivery", style: MyTextStyle.textStyle18blackW400,),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Select Method", style: MyTextStyle.textStyle14blackW800,),
                const SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black,),
              ],
            ),
            onTap: () {
              // TODO: Delivery option page
            },
          ),
          Divider(),

          /// Payment
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Payment", style: MyTextStyle.textStyle18blackW400,),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.payment, color: Colors.blue),
                const SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black,),
              ],
            ),
            onTap: () {
              // TODO: Payment option page
            },
          ),
          Divider(),

          /// Promo Code
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Promo Code", style: MyTextStyle.textStyle18blackW400,),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Pick discount", style: MyTextStyle.textStyle14blackW800,),
                const SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black,),
              ],
            ),
            onTap: () {
              // TODO: Promo code apply
            },
          ),
          Divider(),

          /// Total Cost
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Total Cost", style: MyTextStyle.textStyle18blackW400,),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("\$${totalPrice.toStringAsFixed(2)}", style: MyTextStyle.textStyle14blackW800,),
                const SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black,),
              ],
            ),
          ),
          Divider(),

          const SizedBox(height: 10),
          /// Terms
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     Text("By placing an order you agree to our", style: MyTextStyle.textStyle12blackW400),
          //     Row(
          //       children: [
          //         InkWell(
          //           onTap: () => Navigator.pushNamed(context, "/termsPage"),
          //           child: Text("Terms ", style: MyTextStyle.textStyle12blackW400.copyWith(fontWeight: FontWeight.bold, color: Colors.blue)),
          //         ),
          //         Text("and ", style: MyTextStyle.textStyle12blackW400),
          //         InkWell(
          //           onTap: () => Navigator.pushNamed(context, "/conditionsPage"),
          //           child: Text("Conditions", style: MyTextStyle.textStyle12blackW400.copyWith(fontWeight: FontWeight.bold, color: Colors.blue)),
          //         ),
          //       ],
          //     ),
          //   ],
          // ),
          RichText(
            text: TextSpan(
              style: MyTextStyle.textStyle12blackW400,
              children: [
                TextSpan(text: "By placing an order you agree to our "),
                TextSpan(
                  text: "Terms",
                  style: MyTextStyle.textStyle12blackW400.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => Navigator.pushNamed(context, "/termsPage"),
                ),
                TextSpan(text: " and "),
                TextSpan(
                  text: "Conditions",
                  style: MyTextStyle.textStyle12blackW400.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => Navigator.pushNamed(context, "/conditionsPage"),
                ),
              ],
            ),
          ),
          const Spacer(),

          /// Place Order button
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/order_accept');
              // order confirm using Firebase
              AppUtils.showSuccess(context, "Order placed successfully!",);
            },
            child: CustomButton(text: AppText.placeOrder),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
