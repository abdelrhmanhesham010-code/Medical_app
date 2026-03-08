import 'package:flutter/material.dart';

class SmallButtom extends StatelessWidget {
  const SmallButtom({
    super.key,
    required this.nameBottom,
    required this.colorText,
    required this.colorcontainer,
  });
  final String nameBottom;
  final Color colorText;
  final Color colorcontainer;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: colorcontainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Text(
          nameBottom,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: colorText,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
