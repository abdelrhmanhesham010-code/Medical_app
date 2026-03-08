import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/birth_day_textField.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/email_textfield.dart';
import 'package:medical_app/widgets/logo_image.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  static String id = 'profile_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileAppBar(
                  colorWidget: kprimaryColor,
                  nameProcess: 'Profile',
                ),
                SizedBox(height: 7),
                Center(
                  child: Stack(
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
                ),

                SizedBox(height: 20),

                NormalTextField(
                  hintTextField: 'John Doe',
                  titleOfTextField: 'Full Name',
                ),
                NormalTextField(
                  hintTextField: '+123456789',
                  titleOfTextField: 'Phone Number',
                ),
                NormalTextField(
                  hintTextField: 'Johndoe@example.com',
                  titleOfTextField: 'Email',
                ),
                BirthDayTextField(),
                SizedBox(height: 30),
                Center(
                  child: CustoomBottomFirstPage(
                    loginColorbottom: kprimaryColor,
                    bottomColorText: Colors.white,
                    nameBottom: 'Update Profile',
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
