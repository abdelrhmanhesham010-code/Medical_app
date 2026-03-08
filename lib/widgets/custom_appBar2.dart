import 'package:flutter/material.dart';

class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({
    super.key,
    required this.nameProcess,
    required this.colorWidget,
  });
  final String nameProcess;
  final Color colorWidget;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios_new, color: colorWidget, size: 19),
        ),
        Spacer(),
        Text(
          nameProcess,
          style: TextStyle(
            color: colorWidget,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        Spacer(),
      ],
    );
  }
}
