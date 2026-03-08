import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';
import 'package:medical_app/widgets/custoom_app_bar.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';
import 'package:medical_app/widgets/logo_image.dart';
import 'package:medical_app/widgets/small_icon_with_text.dart';

class DoctorInfo extends StatelessWidget {
  const DoctorInfo({super.key});
  static String id = 'doctor_info';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: Column(
              children: [
                CustomAppBar(nameOfAppBar: 'Doctor Info'),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  height: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xffcad6ff),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          LogoImage(widthLogo: 170, heightLogo: 170),
                          Column(
                            children: [
                              Container(
                                width: 130,
                                // height: 35,
                                decoration: BoxDecoration(
                                  color: kprimaryColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    SmallIcon(
                                      () {},
                                      sMIcon: FontAwesomeIcons.award,
                                      colorContainer: Color(0xffcad6ff),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '15 years',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          'experience',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(vertical: 8),
                                padding: EdgeInsets.all(12),
                                width: 130,
                                // height: 130,
                                decoration: BoxDecoration(
                                  color: kprimaryColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Focus: The impact of hormonal imbalances on skin conditions, specializing in acne, hirsutism, and other skin disorders.',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 20,
                        ),
                        width: 386,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Dr. Alexander Bennett, Ph.D.',
                              style: TextStyle(
                                color: kprimaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              'Dermato-Genetics',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SmallIconWithText(
                            iconkColor: kprimaryColor,
                            backColor: Colors.white,
                            rating: '4  ',
                            nameOfIcon: Icons.star,
                          ),
                          SmallIconWithText(
                            iconkColor: kprimaryColor,
                            backColor: Colors.white,
                            rating: '40 ',
                            nameOfIcon: FontAwesomeIcons.message,
                          ),
                          Spacer(),
                          SmallIconWithText(
                            iconkColor: kprimaryColor,
                            backColor: Colors.white,
                            rating: 'Mon-Sat / 9:00AM -5:00PM',
                            nameOfIcon: Icons.timer,
                          ),
                        ],
                      ),
                      SizedBox(height: 7),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SmallIconWithText(
                            iconkColor: Colors.white,
                            rating: 'Schedule',
                            nameOfIcon: Icons.calendar_month_outlined,
                            backColor: kprimaryColor,
                          ),
                          Container(
                            child: Row(
                              children: [
                                SmallIcon(
                                  () {},
                                  sMIcon: FontAwesomeIcons.i,
                                  colorContainer: Colors.white,
                                ),
                                SmallIcon(
                                  () {},
                                  sMIcon: Icons.question_mark,
                                  colorContainer: Colors.white,
                                ),
                                SmallIcon(
                                  () {},
                                  sMIcon: FontAwesomeIcons.star,
                                  colorContainer: Colors.white,
                                ),
                                SmallIcon(
                                  () {},
                                  sMIcon: FontAwesomeIcons.heart,
                                  colorContainer: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SomeInfoAboutDoctor(title: 'Profile'),
                SomeInfoAboutDoctor(title: 'career path'),
                SomeInfoAboutDoctor(title: 'highlights'),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}

class SomeInfoAboutDoctor extends StatelessWidget {
  const SomeInfoAboutDoctor({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: kprimaryColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}
