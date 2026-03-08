import 'package:flutter/material.dart';

class CustoomBottomFirstPage extends StatelessWidget {
  const CustoomBottomFirstPage({
    super.key,
    required this.loginColorbottom,
    required this.bottomColorText,
    required this.nameBottom,
  });
  final Color loginColorbottom;
  final Color bottomColorText;
  final String nameBottom;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        alignment: Alignment.center,
        // width: 250,
        height: 45,
        decoration: BoxDecoration(
          color: loginColorbottom,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          nameBottom,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: bottomColorText,
          ),
        ),
      ),
    );
  }
}
