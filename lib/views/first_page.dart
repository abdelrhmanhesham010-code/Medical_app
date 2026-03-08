import 'package:flutter/material.dart';
import 'package:medical_app/views/login_page.dart';
import 'package:medical_app/views/sign_up_page.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: SafeArea(
        child: SizedBox(
          // alignment: Alignment.center,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', width: 146, height: 251),
              SizedBox(height: 70),
              SizedBox(
                width: 300,
                height: 50,
                child: Text(
                  textAlign: TextAlign.center,
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                  style: TextStyle(
                    letterSpacing: 0,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, LoginPage.id);
                },
                child: CustoomBottomFirstPage(
                  loginColorbottom: Color(0xff2260FF),
                  bottomColorText: Color(0xffFFFFFF),
                  nameBottom: 'Log In',
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, SignUpPage.id);
                },
                child: CustoomBottomFirstPage(
                  loginColorbottom: Color(0xffCAD6FF),
                  bottomColorText: Color(0xff2260FF),
                  nameBottom: 'Sign Up',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
