import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/appBap_for_helpPage.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';
import 'package:medical_app/widgets/small_buttom.dart';

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});
  static String id = 'help_page';

  @override
  State<HelpPage> createState() => _HelpPageState();
}

bool isEpanded = false;

class _HelpPageState extends State<HelpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarHelpPage(
                colorContainer1: kprimaryColor,
                colorContainer2: k2primaryColor,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Expanded(
                      child: SmallButtom(
                        nameBottom: 'Popular Topic',
                        colorText: Colors.white,
                        colorcontainer: kprimaryColor,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: SmallButtom(
                        nameBottom: 'General',
                        colorText: kprimaryColor,
                        colorcontainer: k2primaryColor,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: SmallButtom(
                        nameBottom: 'Services',
                        colorText: kprimaryColor,
                        colorcontainer: k2primaryColor,
                      ),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                padding: EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: k2primaryColor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Lorem ipsum dolor sit amet?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SmallIcon(
                      () {
                        setState(() {});
                        isEpanded = !isEpanded;
                      },
                      sMIcon: Icons.arrow_drop_down,
                      colorContainer: Colors.white,
                    ),
                  ],
                ),
              ),
              if (isEpanded)
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 50),
                  alignment: Alignment.centerLeft,
                  // width: 280,
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
