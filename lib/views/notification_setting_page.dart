import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/ListNotificationSettingPage.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';

class NotificationSettingPage extends StatelessWidget {
  const NotificationSettingPage({super.key});
  static String id = 'NotificationSettingPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                ProfileAppBar(
                  nameProcess: 'Notification Setting',
                  colorWidget: kprimaryColor,
                ),
                SizedBox(height: 40),
                Column(
                  children: [
                    ListNotificationSettingPage(
                      nameSetting: 'General Notification',
                    ),
                    ListNotificationSettingPage(nameSetting: 'Sound Call'),
                    ListNotificationSettingPage(nameSetting: 'Sound'),
                    ListNotificationSettingPage(nameSetting: 'Special Offers'),
                    ListNotificationSettingPage(nameSetting: 'vibrate'),
                    ListNotificationSettingPage(nameSetting: 'Special Offers'),
                    ListNotificationSettingPage(nameSetting: 'Payments'),
                    ListNotificationSettingPage(
                      nameSetting: 'Promo and discount',
                    ),
                    ListNotificationSettingPage(nameSetting: 'cashback'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
