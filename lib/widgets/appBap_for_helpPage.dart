import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/HelpCenterContactUsPage.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';

class AppBarHelpPage extends StatelessWidget {
  const AppBarHelpPage({
    super.key,
    required this.colorContainer1,
    required this.colorContainer2,
  });
  final Color colorContainer1;
  final Color colorContainer2;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 190,
          color: Color(0xff2260ff),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    ProfileAppBar(
                      nameProcess: 'Help Center',
                      colorWidget: Colors.white,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'how can we help you?',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      height: 40,
                      // width: 300,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextField(
                        style: TextStyle(color: kprimaryColor, fontSize: 14),
                        decoration: InputDecoration(
                          hintStyle: TextStyle(color: k2primaryColor),
                          hintText: 'Search...',
                          prefixIcon: Icon(Icons.search, color: kprimaryColor),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CustoomBottomFirstPage(
                    loginColorbottom: colorContainer1,
                    bottomColorText: Colors.white,
                    nameBottom: 'FAQ',
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, HelpCenterContactUsPage.id);
                  },
                  child: CustoomBottomFirstPage(
                    loginColorbottom: colorContainer2,
                    bottomColorText: Colors.white,
                    nameBottom: 'Contact Us',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
