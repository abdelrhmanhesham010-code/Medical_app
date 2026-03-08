import 'package:flutter/material.dart';
import 'package:medical_app/widgets/custom_buttom_switch.dart';

class ListNotificationSettingPage extends StatelessWidget {
  const ListNotificationSettingPage({super.key, required this.nameSetting});
  final String nameSetting;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            nameSetting,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
          ButtonSwitch(),
        ],
      ),
    );
  }
}
