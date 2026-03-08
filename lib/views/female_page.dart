import 'package:flutter/material.dart';
import 'package:medical_app/widgets/custom_container_raringPage.dart';
import 'package:medical_app/widgets/custoom_app_bar.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';

class FemalePage extends StatelessWidget {
  const FemalePage({super.key});
  static String id = 'female_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
            child: Column(
              children: [
                CustomAppBar(nameOfAppBar: 'Female'),
                SizedBox(height: 10),
                CustomContainerRatingPage(
                  nameDoctor: 'Dr. Olivia Turner, M.D.',
                  departmentDoctor: 'Dermato-Endocrinology',
                  rate: '5',
                ),
                CustomContainerRatingPage(
                  nameDoctor: 'Dr. Olivia Turner, M.D.',
                  departmentDoctor: 'Dermato-Endocrinology',
                  rate: '5',
                ),

                CustomContainerRatingPage(
                  nameDoctor: 'DDr. Sophia Martinez, Ph.D.',
                  departmentDoctor: 'Cosmetic Bioengineering',
                  rate: '4,8',
                ),
                CustomContainerRatingPage(
                  nameDoctor: 'DDr. Sophia Martinez, Ph.D.',
                  departmentDoctor: 'Cosmetic Bioengineering',
                  rate: '4,8',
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
