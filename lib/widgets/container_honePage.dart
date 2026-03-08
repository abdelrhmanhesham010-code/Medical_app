import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custoom_widget_for_day_of_weak_in_homePage.dart';

class ContainerHomePahe extends StatelessWidget {
  const ContainerHomePahe({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      color: Color(0xffCAD6FF),
      width: double.infinity,
      height: 295,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              DayOfWek(i: "9", nameOfDay: 'MON'),
              DayOfWek(i: "10", nameOfDay: 'TUE'),
              DayOfWek(i: "11", nameOfDay: 'WED'),
              DayOfWek(i: "12", nameOfDay: 'THU'),
              DayOfWek(i: "13", nameOfDay: 'FRI'),
              DayOfWek(i: "14", nameOfDay: 'SAT'),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            margin: EdgeInsets.only(top: 20, bottom: 10, left: 10, right: 10),
            // width: 320,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Text(
                    '11 Wednesday - Today',
                    style: TextStyle(
                      color: kprimaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    Container(
                      // padding: EdgeInsets.only(top: 20),
                      child: Column(
                        children: [
                          for (int i = 9; i <= 12; i++)
                            Padding(
                              padding: const EdgeInsets.only(top: 4, bottom: 6),
                              child: Text(
                                '$i AM',
                                style: TextStyle(
                                  color: kprimaryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 320,
                      child: Column(
                        children: [
                          DottedLine(
                            direction: Axis.horizontal,
                            lineLength: double.infinity,
                            dashLength: 2.2,
                            dashColor: kprimaryColor,
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 12,
                            ),
                            // width: 300,
                            // height: 70,
                            decoration: BoxDecoration(
                              color: Color(0xffCAD6FF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'Dr. Olivia Turner, M.D.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: kprimaryColor,
                                      ),
                                    ),
                                    Spacer(),
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Icon(
                                        Icons.check,
                                        size: 11,
                                        color: kprimaryColor,
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(left: 5),
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        size: 11,
                                        color: kprimaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  'Treatment and prevention of skin and photodermatitis.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 5),
                          DottedLine(
                            direction: Axis.horizontal,
                            lineLength: double.infinity,
                            dashLength: 2.2,
                            dashColor: kprimaryColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
