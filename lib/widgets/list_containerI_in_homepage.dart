import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custom_container_doctor_depatment.dart';
import 'package:medical_app/widgets/small_icon_with_text.dart';

class ListOfConatinerInHomePage extends StatelessWidget {
  const ListOfConatinerInHomePage({
    super.key,
    required this.nameDoctor,
    required this.department,
    required this.rating,
    required this.logo,
    required this.messages,
  });
  final String nameDoctor;
  final String department;
  final String rating;
  final String logo;
  final String messages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 5),
      child: Container(
        // width: 300,
        width: double.infinity,
        height: 95,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xffcad6ff),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.white,
                ),
                child: CircleAvatar(
                  backgroundImage: AssetImage(logo),
                  radius: 50,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomContainerContainNameAndDepartmentOfDocor(
                    nameDoctor: nameDoctor,
                    department: department,
                  ),
                  Row(
                    children: [
                      SmallIconWithText(
                        iconkColor: kprimaryColor,
                        backColor: Colors.white,
                        nameOfIcon: FontAwesomeIcons.star,
                        rating: rating,
                      ),
                      SizedBox(width: 5),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 2),
                            FaIcon(
                              FontAwesomeIcons.commentDots,
                              size: 10,
                              color: kprimaryColor,
                            ),
                            SizedBox(width: 5),
                            Text(
                              messages,
                              style: TextStyle(
                                color: kprimaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(width: 7),
                          ],
                        ),
                      ),

                      SizedBox(width: 185),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: FaIcon(
                          FontAwesomeIcons.question,
                          size: 12,
                          color: kprimaryColor,
                        ),
                      ),
                      SizedBox(width: 7),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: FaIcon(
                          FontAwesomeIcons.heartCircleBolt,
                          size: 12,
                          color: kprimaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
