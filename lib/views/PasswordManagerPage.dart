import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/password_textfield.dart';

class PasswordManagerPage extends StatelessWidget {
  const PasswordManagerPage({super.key});
  static String id = 'PasswordManager';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileAppBar(
                  nameProcess: 'Password Manager',
                  colorWidget: kprimaryColor,
                ),
                SizedBox(height: 20),
                PasswordTextfield(titleTextfield: 'CurrentPassword'),
                Padding(
                  padding: const EdgeInsets.only(left: 220),
                  child: InkWell(
                    onTap: () {},
                    child: Text(
                      'forgot password?',
                      style: TextStyle(
                        color: kprimaryColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                PasswordTextfield(titleTextfield: 'New Password'),
                SizedBox(height: 20),
                PasswordTextfield(titleTextfield: 'Confirm New Password'),
                SizedBox(height: 80),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Center(
                    child: CustoomBottomFirstPage(
                      loginColorbottom: kprimaryColor,
                      bottomColorText: Colors.white,
                      nameBottom: 'Change Password',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
