import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/doctor_info.dart';
import 'package:medical_app/widgets/Info_small_widget.dart';
import 'package:medical_app/widgets/custom_container_doctor_depatment.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';
import 'package:medical_app/widgets/logo_image.dart';
import 'package:medical_app/widgets/small_icon_with_text.dart';

class CustomContainerRatingPage extends StatelessWidget {
  const CustomContainerRatingPage({
    super.key,
    required this.nameDoctor,
    required this.departmentDoctor,
    required this.rate,
  });
  final String nameDoctor;
  final String departmentDoctor;
  final String rate;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, DoctorInfo.id);
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        height: 155,
        decoration: BoxDecoration(
          color: Color(0xffcad6ff),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            LogoImage(widthLogo: 90, heightLogo: 100),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SmallIcon(
                      () {},
                      sMIcon: FontAwesomeIcons.award,
                      colorContainer: kprimaryColor.withValues(alpha: 0.3),
                    ),
                    Text(
                      'Professional Doctor',
                      style: TextStyle(
                        fontSize: 12,
                        color: kprimaryColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 120),
                    SmallIconWithText(
                      rating: rate,
                      nameOfIcon: Icons.star,
                      backColor: Colors.white,
                      iconkColor: kprimaryColor,
                    ),
                  ],
                ),
                SizedBox(height: 5),
                CustomContainerContainNameAndDepartmentOfDocor(
                  nameDoctor: nameDoctor,
                  department: departmentDoctor,
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SmallInfoWidget(),
                    SizedBox(width: 140),
                    Row(
                      children: [
                        SmallIcon(
                          () {},
                          sMIcon: Icons.calendar_month_outlined,
                          colorContainer: Colors.white,
                        ),
                        SmallIcon(
                          () {},
                          sMIcon: FontAwesomeIcons.info,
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}
