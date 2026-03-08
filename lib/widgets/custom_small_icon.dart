import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';

class SmallIcon extends StatelessWidget {
  const SmallIcon(
    this.onTab, {
    super.key,
    required this.sMIcon,
    required this.colorContainer,
  });
  final IconData sMIcon;
  final void Function()? onTab;

  final Color colorContainer;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 3),
        alignment: Alignment.center,
        width: 27,
        height: 26,
        decoration: BoxDecoration(
          color: colorContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: FaIcon(sMIcon, size: 18, color: kprimaryColor),
      ),
    );
  }
}
