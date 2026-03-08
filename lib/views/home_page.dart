import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/doctors_page.dart';
import 'package:medical_app/views/notification_page.dart';
import 'package:medical_app/views/setting_page.dart';
import 'package:medical_app/widgets/container_honePage.dart';

import 'package:medical_app/widgets/custtom_NavBar.dart';
import 'package:medical_app/widgets/list_containerI_in_homepage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static String id = 'home_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            // color: Colors.white,
                            // borderRadius: BorderRadius.circular(25),
                          ),
                          child: CircleAvatar(
                            radius: 50,

                            backgroundImage: AssetImage(
                              'assets/images/llllllll.png',
                            ),
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                        Container(
                          height: 60,
                          // alignment: Alignment.centerLeft,
                          margin: EdgeInsets.only(top: 25, left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi, WelcomeBack',
                                style: TextStyle(
                                  color: kprimaryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                'John Doe',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, NotificationPage.id);
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Color(0xffCAD6FF),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Badge(
                              backgroundColor: kprimaryColor,
                              smallSize: 8,

                              alignment: Alignment.topRight,
                              child: Icon(Icons.notifications_none, size: 22),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, SettingPage.id);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            alignment: Alignment.center,
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Color(0xffCAD6FF),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Icon(Icons.settings_outlined, size: 22),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, DoctorsPage.id);
                              },
                              child: FaIcon(
                                FontAwesomeIcons.stethoscope,
                                color: kprimaryColor,
                                size: 18,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Doctor',
                              style: TextStyle(
                                color: kprimaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 25),
                        Column(
                          children: [
                            FaIcon(
                              FontAwesomeIcons.heart,
                              color: kprimaryColor,
                              size: 18,
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Favorite',
                              style: TextStyle(
                                color: kprimaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          width: 220,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xffcad6ff),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextFormField(
                            style: TextStyle(
                              color: kprimaryColor,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              focusColor: Colors.red,
                              border: InputBorder.none,
                              prefixIcon: Container(
                                margin: EdgeInsets.all(4),
                                alignment: Alignment.center,
                                width: 10,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: FaIcon(
                                  FontAwesomeIcons.sliders,
                                  size: 16,
                                ),
                              ),
                              suffixIcon: Container(
                                margin: EdgeInsets.all(4),
                                alignment: Alignment.center,
                                width: 10,
                                height: 20,
                                decoration: BoxDecoration(
                                  // color: Colors.white,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: FaIcon(
                                  FontAwesomeIcons.magnifyingGlass,
                                  color: kprimaryColor,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // SizedBox(height: 10),
                  ],
                ),
              ),
              ContainerHomePahe(),
              ListOfConatinerInHomePage(
                nameDoctor: 'Dr. Olivia Turner, M.D.',
                department: 'Dermato-Endocrinology',
                logo: 'assets/images/llllllll.png',
                messages: '60',
                rating: '5',
              ),
              ListOfConatinerInHomePage(
                nameDoctor: 'Dr. Alexander Bennett, Ph.D.',
                department: 'Dermato-Genetics',
                logo: 'assets/images/llllllll.png',
                messages: '40',
                rating: '4.5',
              ),
              ListOfConatinerInHomePage(
                nameDoctor: 'Dr. Sophia Martinez, Ph.D.',
                department: 'Cosmetic Bioengineering',
                logo: 'assets/images/llllllll.png',
                messages: '150',
                rating: '5',
              ),
              ListOfConatinerInHomePage(
                nameDoctor: 'vDr. Michael Davidson, M.D.',
                department: 'Nano-Dermatology',
                logo: 'assets/images/llllllll.png',
                messages: '90',
                rating: '4.8',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}
