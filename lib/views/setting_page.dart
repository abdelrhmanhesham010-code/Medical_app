import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/PasswordManagerPage.dart';
import 'package:medical_app/views/notification_setting_page.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/list_of_items_myprofile_page.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});
  static String id = 'setting_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                ProfileAppBar(
                  nameProcess: 'Settings',
                  colorWidget: kprimaryColor,
                ),
                SizedBox(height: 50),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, NotificationSettingPage.id);
                  },
                  child: ItemProfilePage(
                    nName: 'Notificatin Setting',
                    colorOfArrow: kprimaryColor,
                    nameOfArrow: Icons.arrow_forward_ios_rounded,
                    nameOfIcon: Icons.lightbulb_outline,
                  ),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, PasswordManagerPage.id);
                  },
                  child: ItemProfilePage(
                    nName: 'password manager',
                    colorOfArrow: kprimaryColor,
                    nameOfArrow: Icons.arrow_forward_ios_rounded,
                    nameOfIcon: Icons.key_rounded,
                  ),
                ),
                SizedBox(height: 20),
                ItemProfilePage(
                  nName: 'Delete Account',
                  colorOfArrow: kprimaryColor,
                  nameOfArrow: Icons.arrow_forward_ios_rounded,
                  nameOfIcon: Icons.person,
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
