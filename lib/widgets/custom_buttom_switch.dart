import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';

class ButtonSwitch extends StatefulWidget {
  const ButtonSwitch({super.key});

  @override
  State<ButtonSwitch> createState() => _ButtonSwitchState();
}

bool isSwitch = false;

class _ButtonSwitchState extends State<ButtonSwitch> {
  @override
  Widget build(BuildContext context) {
    return Switch(
      hoverColor: Color(Colors.transparent.toARGB32()),
      trackOutlineWidth: WidgetStatePropertyAll(0),
      trackOutlineColor: WidgetStatePropertyAll(Colors.white),
      activeThumbColor: Color(Colors.white.toARGB32()),
      activeTrackColor: kprimaryColor,
      inactiveThumbColor: Color(Colors.white.toARGB32()),
      inactiveTrackColor: k2primaryColor,
      value: isSwitch,
      onChanged: (value) {
        isSwitch = value;
        setState(() {});
      },
    );
  }
}
