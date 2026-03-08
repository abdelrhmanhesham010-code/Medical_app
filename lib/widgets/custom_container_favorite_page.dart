import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custom_container_doctor_depatment.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';
import 'package:medical_app/widgets/logo_image.dart';

class ContainerFavoritePage extends StatelessWidget {
  const ContainerFavoritePage({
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
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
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
                  SizedBox(width: 170),
                ],
              ),
              SizedBox(height: 5),
              CustomContainerContainNameAndDepartmentOfDocor(
                nameDoctor: nameDoctor,
                department: departmentDoctor,
              ),
              SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                  color: kprimaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 100),
                  child: Text(
                    'Make Appointment',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
