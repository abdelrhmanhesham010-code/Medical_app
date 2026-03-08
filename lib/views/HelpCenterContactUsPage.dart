import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/appBap_for_helpPage.dart';
import 'package:medical_app/widgets/list_of_items_myprofile_page.dart';

class HelpCenterContactUsPage extends StatelessWidget {
  const HelpCenterContactUsPage({super.key});
  static String id = 'HelpCenterContactUsPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              AppBarHelpPage(
                colorContainer2: kprimaryColor,
                colorContainer1: k2primaryColor,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    ItemProfilePage(
                      nName: 'Customer Service',
                      colorOfArrow: kprimaryColor,
                      nameOfArrow: Icons.arrow_drop_down,
                      nameOfIcon: Icons.support,
                    ),
                    ItemProfilePage(
                      nName: 'website',
                      colorOfArrow: kprimaryColor,
                      nameOfArrow: Icons.arrow_drop_down,
                      nameOfIcon: Icons.web_asset,
                    ),
                    ItemProfilePage(
                      nName: 'Whatsapp',
                      colorOfArrow: kprimaryColor,
                      nameOfArrow: Icons.arrow_drop_down,
                      nameOfIcon: FontAwesomeIcons.whatsapp,
                    ),
                    ItemProfilePage(
                      nName: 'Facebook',
                      colorOfArrow: kprimaryColor,
                      nameOfArrow: Icons.arrow_drop_down,
                      nameOfIcon: Icons.facebook,
                    ),
                    ItemProfilePage(
                      nName: 'Instagram',
                      colorOfArrow: kprimaryColor,
                      nameOfArrow: Icons.arrow_drop_down,
                      nameOfIcon: FontAwesomeIcons.instagram,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
