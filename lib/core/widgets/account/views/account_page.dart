import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:dokan_bazar/core/constants/app_text_styles.dart';
import 'package:dokan_bazar/core/constants/app_text.dart';
import 'package:dokan_bazar/services/auth_service.dart';
import '../../common/custom_button.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  User? _user;
  String? userName;
  String? email;
  String? profilePic;
  bool notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    _user = FirebaseAuth.instance.currentUser;
    if (_user != null) {
      _fetchUserData();
    }
  }

  Future<void> _fetchUserData() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(_user!.uid)
          .get();

      if (doc.exists) {
        setState(() {
          userName = doc.data()?['name'] ?? _user!.displayName ?? "User";
          email = doc.data()?['email'] ?? _user!.email ?? "";
          profilePic = doc.data()?['photoURL'] ?? _user!.photoURL;
        });
      }
    } catch (e) {
      debugPrint("Error fetching user data: $e");
    }
  }

  Future<void> _logout() async {
    await GoogleSignInService.signOut();
    if (mounted) {
      Navigator.pushReplacementNamed(context, "/sign_in");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          /// Profile Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: profilePic != null
                      ? NetworkImage(profilePic!)
                      : const AssetImage("images/default_user.png") as ImageProvider,
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            userName ?? "Loading...", // if long userName then how to responsive the text?
                            style: MyTextStyle.textStyle18black(context),
                          ),
                          const SizedBox(width: 5),
                          const Icon(Icons.edit, size: 16, color: Colors.green),
                        ],
                      ),
                      Text(
                        email ?? "",
                        style: MyTextStyle.textStyle14blackW400,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// Menu List
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: Text("Orders", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/ordersPage"),
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text("My Details", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/myDetailsPage"),
                ),
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text("Delivery Address", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/deliveryAddressPage"),
                ),
                ListTile(
                  leading: const Icon(Icons.credit_card_outlined),
                  title: Text("Payment Methods", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/paymentMethodsPage"),
                ),
                ListTile(
                  leading: const Icon(Icons.local_offer_outlined),
                  title: Text("Promo Code", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/promoCodePage"),
                ),
                ListTile(
                  leading: const Icon(Icons.notifications_none),
                  title: Text("Notifications", style: MyTextStyle.textStyle18blackW500),
                  trailing: Switch(
                    value: notificationsEnabled,
                    onChanged: (val) {
                      setState(() => notificationsEnabled = val);
                    },
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: Text("Help", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/helpPage"),
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text("About", style: MyTextStyle.textStyle18blackW500),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.pushNamed(context, "/aboutPage"),
                ),
              ],
            ),
          ),

          /// Logout Button
          InkWell(
            onTap: _logout,
            child: CustomButton(text: AppText.logOut),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
