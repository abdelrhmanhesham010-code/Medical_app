import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/Payment_Method_Page.dart';
import 'package:medical_app/views/Privacy_Policy.dart';
import 'package:medical_app/views/first_page.dart';
import 'package:medical_app/views/help_page.dart';

import 'package:medical_app/views/profile_page.dart';
import 'package:medical_app/views/setting_page.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';
import 'package:medical_app/widgets/list_of_items_myprofile_page.dart';
import 'package:medical_app/widgets/logo_image.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({super.key});
  static String id = 'profille_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ProfileAppBar(
                  colorWidget: kprimaryColor,
                  nameProcess: 'My Profile',
                ),
                SizedBox(height: 7),
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    LogoImage(widthLogo: 110, heightLogo: 110),
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: kprimaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.edit_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'John Doe',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 20),
                ItemProfilePage(
                  nameOfArrow: Icons.arrow_forward_ios_outlined,
                  nName: 'Profile',
                  ontab: () {
                    Navigator.pushNamed(context, ProfilePage.id);
                  },
                  colorOfArrow: k2primaryColor,
                  nameOfIcon: Icons.person_2_rounded,
                ),
                ItemProfilePage(
                  nameOfArrow: Icons.arrow_forward_ios_outlined,
                  nName: 'Favorite',
                  colorOfArrow: k2primaryColor,
                  nameOfIcon: Icons.favorite_border,
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, PaymentMethodPage.id);
                  },
                  child: ItemProfilePage(
                    nameOfArrow: Icons.arrow_forward_ios_outlined,
                    nName: 'Payment Method',
                    colorOfArrow: k2primaryColor,
                    nameOfIcon: Icons.payment,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, PrivacyPolicyPage.id);
                  },
                  child: ItemProfilePage(
                    nameOfArrow: Icons.arrow_forward_ios_outlined,
                    nName: 'Privacy Policy',
                    colorOfArrow: k2primaryColor,
                    nameOfIcon: Icons.privacy_tip_outlined,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, SettingPage.id);
                  },
                  child: ItemProfilePage(
                    nameOfArrow: Icons.arrow_forward_ios_outlined,
                    nName: 'Settings',
                    colorOfArrow: k2primaryColor,
                    nameOfIcon: Icons.settings,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, HelpPage.id);
                  },
                  child: ItemProfilePage(
                    nameOfArrow: Icons.arrow_forward_ios_outlined,
                    nName: 'Help',
                    colorOfArrow: k2primaryColor,
                    nameOfIcon: Icons.help_outline_sharp,
                  ),
                ),
                InkWell(
                  onTap: () {
                    showSheet(context);
                  },
                  child: ItemProfilePage(
                    nameOfArrow: Icons.arrow_forward_ios_outlined,
                    nName: 'Logout',
                    colorOfArrow: k2primaryColor,
                    nameOfIcon: Icons.logout,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}

// method for bottom sheet
Future showSheet(BuildContext context) {
  return showModalBottomSheet(
    context: (context),
    builder: (context) => SizedBox(
      // decoration: BoxDecoration(borderRadius: BorderRadius.circular(40)),
      height: 240,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              'Logout',
              style: TextStyle(
                color: kprimaryColor,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'are you sure you want to log out?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: CustoomBottomFirstPage(
                        loginColorbottom: k2primaryColor,
                        bottomColorText: kprimaryColor,
                        nameBottom: 'Cancel',
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => FirstPage()),
                        );
                      },
                      child: CustoomBottomFirstPage(
                        loginColorbottom: kprimaryColor,
                        bottomColorText: Colors.white,
                        nameBottom: 'Yes,Logout',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
