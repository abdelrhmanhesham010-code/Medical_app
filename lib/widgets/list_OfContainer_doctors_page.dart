import 'package:flutter/material.dart';

import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/doctor_info.dart';
import 'package:medical_app/widgets/Info_small_widget.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';
import 'package:medical_app/widgets/logo_image.dart';

class CustomContainerDoctorsPage extends StatelessWidget {
  const CustomContainerDoctorsPage({
    super.key,
    required this.nameDoctor,
    required this.departmentDoctor,
  });
  final String nameDoctor;
  final String departmentDoctor;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Color(0xffcad6ff),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, DoctorInfo.id);
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  LogoImage(widthLogo: 130, heightLogo: 130),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nameDoctor,
                          style: TextStyle(
                            color: kprimaryColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          departmentDoctor,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            SmallInfoWidget(),
                            SizedBox(width: 7),
                            SmallIcon(
                              () {},
                              sMIcon: Icons.calendar_month,
                              colorContainer: Colors.white,
                            ),

                            SmallIcon(
                              () {},
                              sMIcon: Icons.info,
                              colorContainer: Colors.white,
                            ),
                            SmallIcon(
                              () {},
                              sMIcon: Icons.question_mark,
                              colorContainer: Colors.white,
                            ),
                            SmallIcon(
                              () {},
                              sMIcon: Icons.favorite_border,
                              colorContainer: Colors.white,
                            ),
                          ],
                        ),
                      ],
                    ),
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
