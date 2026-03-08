import 'package:flutter/material.dart';

import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/favorite_services_page.dart';

import 'package:medical_app/widgets/custom_container_favorite_page.dart';
import 'package:medical_app/widgets/custoom_app_bar.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});
  static String id = 'Favorite_page';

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
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: CustoomBottomFirstPage(
                          loginColorbottom: kprimaryColor,
                          bottomColorText: k2primaryColor,
                          nameBottom: 'Doctors',
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, FavoriteServicesPage.id);
                        },
                        child: CustoomBottomFirstPage(
                          loginColorbottom: k2primaryColor,
                          bottomColorText: kprimaryColor,
                          nameBottom: 'Services',
                        ),
                      ),
                    ),
                  ],
                ),
                ContainerFavoritePage(
                  nameDoctor: 'Dr. Olivia Turner, M.D.',
                  departmentDoctor: 'Dermato-Endocrinology',
                ),
                ContainerFavoritePage(
                  nameDoctor: 'Dr. Alexander Bennett, Ph.D.',
                  departmentDoctor: 'Dermato-Genetics',
                ),
                ContainerFavoritePage(
                  nameDoctor: 'Dr. Michael Davidson, M.D.',
                  departmentDoctor: 'Solar Dermatology',
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}
