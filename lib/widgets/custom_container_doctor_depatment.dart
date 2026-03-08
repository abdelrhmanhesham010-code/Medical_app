import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';

class CustomContainerContainNameAndDepartmentOfDocor extends StatelessWidget {
  const CustomContainerContainNameAndDepartmentOfDocor({
    super.key,
    required this.nameDoctor,
    required this.department,
  });

  final String nameDoctor;
  final String department;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.symmetric(vertical: 3, horizontal: 10),
      width: 320,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      // height: 45,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nameDoctor,
              style: TextStyle(
                color: kprimaryColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              department,
              style: TextStyle(
                // color: kprimaryColor,/
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
