import 'package:flutter/material.dart';

class LogoImage extends StatelessWidget {
  const LogoImage({
    super.key,
    required this.widthLogo,
    required this.heightLogo,
  });
  final double widthLogo;
  final double heightLogo;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widthLogo,
      height: heightLogo,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(60),
        color: Colors.white,
      ),
      child: CircleAvatar(),
    );
  }
}
