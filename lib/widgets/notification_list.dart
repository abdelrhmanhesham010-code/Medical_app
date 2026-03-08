import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';

class NotificationList extends StatefulWidget {
  const NotificationList({
    super.key,
    required this.nameNotification,
    required this.durationNotification,
    required this.iconNotification,
  });
  final String nameNotification;
  final String durationNotification;
  final IconData iconNotification;

  @override
  State<NotificationList> createState() => _NotificationListState();
}

bool isHover = false;

class _NotificationListState extends State<NotificationList> {
  // final Color? colorNotification;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          isHover = true;
        });
      },

      onExit: (_) {
        setState(() {
          isHover = false;
        });
      },
      child: Container(
        // width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        color: isHover ? k2primaryColor : null,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: kprimaryColor,
                borderRadius: BorderRadius.circular(40),
              ),
              width: 50,
              height: 50,
              child: Icon(widget.iconNotification, color: k2primaryColor),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Text(
                        widget.nameNotification,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    // SizedBox(width: 90),
                  ],
                ),
                SizedBox(
                  width: 280,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              widget.durationNotification,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}
