import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/favorite_page.dart';
import 'package:medical_app/views/female_page.dart';
import 'package:medical_app/views/male_page.dart';
import 'package:medical_app/views/rating_page.dart';
import 'package:medical_app/widgets/Info_small_widget.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.nameOfAppBar});
  final String nameOfAppBar;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 19,
                    color: kprimaryColor,
                  ),
                ),
                Spacer(),
                Text(
                  nameOfAppBar,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: kprimaryColor,
                  ),
                ),
                Spacer(),
                SizedBox(
                  child: Row(
                    children: [
                      SmallIcon(
                        () {},
                        colorContainer: Color(0xffcad6ff),
                        sMIcon: FontAwesomeIcons.magnifyingGlass,
                      ),
                      SizedBox(width: 5),
                      SmallIcon(
                        () {},
                        colorContainer: Color(0xffcad6ff),
                        sMIcon: FontAwesomeIcons.sliders,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'Sort By',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
                SmallInfoWidget(),

                SmallIcon(
                  () {
                    Navigator.pushNamed(context, RatingPage.id);
                  },
                  colorContainer: Color(0xffcad6ff),
                  sMIcon: FontAwesomeIcons.star,
                ),
                SmallIcon(
                  () {
                    Navigator.pushNamed(context, FavoritePage.id);
                  },
                  colorContainer: Color(0xffcad6ff),
                  sMIcon: FontAwesomeIcons.heart,
                ),
                SmallIcon(
                  () {
                    Navigator.pushNamed(context, FemalePage.id);
                  },
                  colorContainer: Color(0xffcad6ff),
                  sMIcon: FontAwesomeIcons.venus,
                ),
                SmallIcon(
                  () {
                    Navigator.pushNamed(context, MalePage.id);
                  },
                  colorContainer: Color(0xffcad6ff),
                  sMIcon: FontAwesomeIcons.mars,
                ),
              ],
            ),
            // SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
