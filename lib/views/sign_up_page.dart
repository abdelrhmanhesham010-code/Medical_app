import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:medical_app/consts/color.dart';

import 'package:medical_app/views/login_page.dart';
import 'package:medical_app/widgets/birth_day_textField.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/email_textfield.dart';
import 'package:medical_app/widgets/password_textfield.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});
  static String id = 'Sign_up';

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
                Row(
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
                    // SizedBox(width: 150),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 120),
                      child: Text(
                        textAlign: TextAlign.center,
                        'New Account',
                        style: TextStyle(
                          letterSpacing: 0,
                          fontSize: 24,
                          color: kprimaryColor,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Column(
                    children: [
                      NormalTextField(
                        titleOfTextField: 'Full Name',
                        hintTextField: 'example@example.com',
                      ),
                      PasswordTextfield(
                        hintTextField: '************',
                        titleTextfield: 'Password',
                      ),
                      NormalTextField(
                        hintTextField: 'example@example.com',
                        titleOfTextField: 'Email',
                      ),
                      NormalTextField(
                        hintTextField: 'example@example.com',
                        titleOfTextField: 'Mobile Number',
                      ),
                      BirthDayTextField(),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 20),
                        width: 273,
                        // height: 30,
                        child: Column(
                          children: [
                            Text(
                              'By continuing, you agree to',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.all(0),
                                  ),
                                  onPressed: () {},
                                  child: Text(
                                    'Terms of Use ',
                                    style: TextStyle(
                                      height: -1.7,
                                      fontSize: 12,
                                      color: kprimaryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  'and ',
                                  style: TextStyle(
                                    height: -1.7,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextButton(
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                  ),
                                  onPressed: () {},

                                  child: Text(
                                    'Privicy Policy',
                                    style: TextStyle(
                                      height: -1.7,
                                      fontSize: 12,
                                      color: kprimaryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            CustoomBottomFirstPage(
                              bottomColorText: Colors.white,
                              nameBottom: 'Sign Up',
                              loginColorbottom: kprimaryColor,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'or sign up with',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          // horizontal: 70,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Container(
                              margin: EdgeInsets.only(right: 3),
                              decoration: BoxDecoration(
                                color: Color(0xff809CFF).withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: FaIcon(
                                  FontAwesomeIcons.google,
                                  size: 20,
                                  color: kprimaryColor,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 6),
                              decoration: BoxDecoration(
                                color: Color(0xff809CFF).withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: FaIcon(
                                  FontAwesomeIcons.facebook,
                                  size: 20,
                                  color: kprimaryColor,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 9),
                              decoration: BoxDecoration(
                                color: Color(0xff809CFF).withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.fingerprint,
                                  size: 20,
                                  fontWeight: FontWeight.w600,
                                  color: kprimaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'already have an account? ',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0,
                              color: Color(0xff070707),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, LoginPage.id);
                            },
                            child: Text(
                              'Log in',
                              style: TextStyle(
                                fontSize: 12,
                                color: kprimaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
