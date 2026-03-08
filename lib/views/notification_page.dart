import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';
import 'package:medical_app/widgets/notification_list.dart';
import 'package:medical_app/widgets/small_buttom.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});
  static String id = 'notification_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.arrow_back_ios_rounded,
                          color: kprimaryColor,
                        ),
                        Text(
                          'Notification',
                          style: TextStyle(
                            color: kprimaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Container(
                          // alignment: Alignment.center,
                          width: 60,
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: k2primaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Badge(
                            alignment: Alignment.centerRight,
                            backgroundColor: kprimaryColor,
                            child: Text(
                              'News',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SmallButtom(
                          nameBottom: 'Today',
                          colorText: kprimaryColor,
                          colorcontainer: k2primaryColor,
                        ),
                        Text(
                          'Mark all ',
                          style: TextStyle(
                            color: kprimaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              NotificationList(
                durationNotification: '2 M',
                nameNotification: 'scheduled appointment',
                iconNotification: Icons.calendar_month_outlined,
              ),
              SizedBox(height: 20),
              NotificationList(
                durationNotification: '2 H',
                nameNotification: 'scheduled Change',
                iconNotification: Icons.calendar_month_outlined,
              ),
              SizedBox(height: 20),
              NotificationList(
                durationNotification: '2 H',
                nameNotification: 'medical notes',
                iconNotification: Icons.notes,
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                width: 100,
                child: SmallButtom(
                  nameBottom: 'Yesterday',
                  colorText: kprimaryColor,
                  colorcontainer: k2primaryColor,
                ),
              ),
              NotificationList(
                nameNotification: 'medical history update',
                durationNotification: '5 D',
                iconNotification: Icons.chat,
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}
