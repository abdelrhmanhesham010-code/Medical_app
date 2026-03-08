import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/first_page.dart';
import 'package:medical_app/views/home_page.dart';
import 'package:medical_app/views/set_password_page.dart';
import 'package:medical_app/views/sign_up_page.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/email_textfield.dart';
import 'package:medical_app/widgets/password_textfield.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  static String id = 'Login_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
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
                          MaterialPageRoute(builder: (context) => FirstPage()),
                        );
                      },
                      child: Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: kprimaryColor,
                      ),
                    ),
                    // SizedBox(width: 150),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 170),
                      child: Text(
                        textAlign: TextAlign.center,
                        'Log In',
                        style: TextStyle(
                          letterSpacing: 0,
                          fontSize: 24,
                          color: kprimaryColor,

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: kprimaryColor,
                  ),
                ),
                Text(
                  'Lorem ipsum dolor do klnflkn  sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',

                  style: TextStyle(
                    letterSpacing: 0,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff070707),
                  ),
                ),
                // text feild for email
                NormalTextField(
                  titleOfTextField: 'Email or Mobile Number',
                  hintTextField: 'example@example.com',
                ),
                // text feild for password
                PasswordTextfield(
                  titleTextfield: 'Password',
                  hintTextField: '**************',
                ),
                InkWell(
                  hoverColor: Color(0xffffffff),
                  onTap: () {
                    Navigator.pushNamed(context, SetPasswordPage.id);
                  },
                  child: Container(
                    padding: EdgeInsets.only(right: 90),
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Forget Password',
                      style: TextStyle(
                        color: kprimaryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40),
                Container(
                  alignment: Alignment.center,
                  child: InkWell(
                    hoverColor: Color(0xffffffff),
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    },
                    child: CustoomBottomFirstPage(
                      loginColorbottom: kprimaryColor,
                      bottomColorText: Color(0xffffffff),
                      nameBottom: 'Log In',
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Container(
                  alignment: Alignment.center,
                  child: Column(
                    children: [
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
                            'Don’t have an account?',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0,
                              color: Color(0xff070707),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, SignUpPage.id);
                            },
                            child: Text(
                              'Sign Up',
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
