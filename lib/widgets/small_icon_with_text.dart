import 'package:flutter/material.dart';

class SmallIconWithText extends StatelessWidget {
  const SmallIconWithText({
    super.key,
    required this.rating,
    required this.nameOfIcon,
    required this.backColor,
    required this.iconkColor,
  });

  final String rating;
  final Color backColor;
  final Color iconkColor;
  final IconData nameOfIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      decoration: BoxDecoration(
        color: backColor,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          SizedBox(width: 2),
          Icon(nameOfIcon, color: iconkColor, size: 10),
          SizedBox(width: 5),
          Text(
            rating,
            style: TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 7),
        ],
      ),
    );
  }
}
