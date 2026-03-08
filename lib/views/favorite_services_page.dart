import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';
import 'package:medical_app/widgets/custoom_app_bar.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';

class FavoriteServicesPage extends StatefulWidget {
  const FavoriteServicesPage({super.key});
  static String id = 'services_page';

  @override
  State<FavoriteServicesPage> createState() => _FavoriteServicesPageState();
}

bool isExpanded = true;

class _FavoriteServicesPageState extends State<FavoriteServicesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
            child: Column(
              children: [
                CustomAppBar(nameOfAppBar: 'Favorite'),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: CustoomBottomFirstPage(
                        loginColorbottom: k2primaryColor,
                        bottomColorText: kprimaryColor,
                        nameBottom: 'Doctors',
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // Navigator.pushNamed(context, FavoriteServicesPage.id);
                      },
                      child: CustoomBottomFirstPage(
                        loginColorbottom: kprimaryColor,
                        bottomColorText: k2primaryColor,
                        nameBottom: 'Services',
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: kprimaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 3,
                        ),
                        child: Row(
                          children: [
                            SmallIcon(
                              () {},
                              sMIcon: Icons.favorite,
                              colorContainer: k2primaryColor,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Dermato-Endocrinology',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 155),
                            SmallIcon(
                              () {
                                setState(() {});
                                isExpanded = !isExpanded;
                              },
                              sMIcon: Icons.keyboard_arrow_down_outlined,
                              colorContainer: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (isExpanded)
                  Column(
                    children: [
                      SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: k2primaryColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        height: 100,
                        child: Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 10, bottom: 20),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: k2primaryColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        height: 50,
                        child: Text(
                          'looking doctors',
                          style: TextStyle(
                            color: kprimaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                // Text('data'),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}
