import 'package:flutter/material.dart';
import 'package:medical_app/widgets/custom_container_raringPage.dart';
import 'package:medical_app/widgets/custoom_app_bar.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';

class MalePage extends StatelessWidget {
  const MalePage({super.key});
  static String id = 'malr_psge';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
            child: Column(
              children: [
                CustomAppBar(nameOfAppBar: 'Male'),
                SizedBox(height: 10),

                CustomContainerRatingPage(
                  nameDoctor: 'Dr. Alexander Bennett, Ph.D.',
                  departmentDoctor: 'Dermato-Genetics',
                  rate: '5',
                ),
                CustomContainerRatingPage(
                  nameDoctor: 'Dr. Alexander Bennett, Ph.D.',
                  departmentDoctor: 'Dermato-Genetics',
                  rate: '5',
                ),
                CustomContainerRatingPage(
                  nameDoctor: 'Dr. Michael Davidson, M.D.',
                  departmentDoctor: 'Solar Dermatology',
                  rate: '4,9',
                ),
                CustomContainerRatingPage(
                  nameDoctor: 'Dr. Michael Davidson, M.D.',
                  departmentDoctor: 'Solar Dermatology',
                  rate: '4,9',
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
