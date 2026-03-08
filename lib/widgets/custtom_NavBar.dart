import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/Myprofile_page.dart';
import 'package:medical_app/views/home_page.dart';

class CusttomNavbar extends StatefulWidget {
  const CusttomNavbar({super.key});

  @override
  State<CusttomNavbar> createState() => _CusttomNavbarState();
}

bool ishover = false;

class _CusttomNavbarState extends State<CusttomNavbar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      // width: 100,
      height: 50,
      decoration: BoxDecoration(
        color: kprimaryColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          InkWell(
            onTap: () {
              Navigator.of(context).pushReplacementNamed(HomePage.id);
            },
            child: FaIcon(FontAwesomeIcons.house, color: Color(0xff00278C)),
          ),
          MouseRegion(
            child: FaIcon(FontAwesomeIcons.comments, color: Colors.white),
          ),
          MouseRegion(
            onEnter: (_) => setState(() {
              ishover = true;
            }),
            onExit: (_) => setState(() {
              ishover = false;
            }),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, MyProfilePage.id);
              },
              child: Icon(
                Icons.person_outline,
                color: ishover ? k2primaryColor : Colors.white,
              ),
            ),
          ),
          Icon(
            Icons.calendar_month_outlined,
            fontWeight: FontWeight.w100,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
