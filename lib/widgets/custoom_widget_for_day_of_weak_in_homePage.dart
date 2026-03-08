import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';

class DayOfWek extends StatelessWidget {
  const DayOfWek({super.key, required this.i, required this.nameOfDay});

  final String i;

  final String nameOfDay;

  @override
  Widget build(BuildContext context) {
    switch (nameOfDay) {
      case 'WED' || 'FRI' || 'SAT':
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          alignment: Alignment.center,
          // margin: EdgeInsets.symmetric(horizontal: 10),
          width: 55,
          height: 75,
          decoration: BoxDecoration(
            color: kprimaryColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                i,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Text(
                nameOfDay,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      default:
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          alignment: Alignment.center,
          // margin: EdgeInsets.symmetric(horizontal: 10),
          width: 55,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                i.toString(),
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              Text(
                nameOfDay,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        );
    }
  }
}
