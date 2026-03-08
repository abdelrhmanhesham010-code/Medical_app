import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/login_page.dart';
import 'package:medical_app/widgets/password_textfield.dart';

class SetPasswordPage extends StatelessWidget {
  const SetPasswordPage({super.key});
  static String id = 'Set_Password';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: Icon(
                      Icons.arrow_back_ios_new_outlined,
                      color: kprimaryColor,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'Set Password',
                    style: TextStyle(
                      letterSpacing: 0,
                      fontSize: 24,
                      color: kprimaryColor,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                ],
              ),
              Text(
                'Lorem ipsum dolor  consectetur  sit amet, consectetur  adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 40),
              PasswordTextfield(
                titleTextfield: 'Password',
                hintTextField: '**************',
              ),
              PasswordTextfield(
                titleTextfield: 'Confirm Password',
                hintTextField: '**************',
              ),
              SizedBox(height: 40),
              Center(
                child: InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, LoginPage.id);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 280,
                    height: 50,
                    decoration: BoxDecoration(
                      color: kprimaryColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'Create new password',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
