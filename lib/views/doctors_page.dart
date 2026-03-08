import 'package:flutter/material.dart';
import 'package:medical_app/widgets/custoom_app_bar.dart';
import 'package:medical_app/widgets/custtom_NavBar.dart';
import 'package:medical_app/widgets/list_OfContainer_doctors_page.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});
  static String id = 'doctor_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
                child: Column(
                  children: [
                    CustomAppBar(nameOfAppBar: 'Doctors'),
                    Column(
                      children: [
                        CustomContainerDoctorsPage(
                          nameDoctor: 'Dr. Alexander Bennett, Ph.D.',
                          departmentDoctor: 'Dermato-Genetics',
                        ),
                        CustomContainerDoctorsPage(
                          nameDoctor: 'Dr. Michael Davidson, M.D.',
                          departmentDoctor: 'Solar Dermatology',
                        ),
                        CustomContainerDoctorsPage(
                          nameDoctor: 'Dr. Olivia Turner, M.D.',
                          departmentDoctor: 'Dermato-Genetics',
                        ),
                        CustomContainerDoctorsPage(
                          nameDoctor: 'Dr. Sophia Martinez, Ph.D.',
                          departmentDoctor: 'Dermato-Genetics',
                        ),
                        CustomContainerDoctorsPage(
                          nameDoctor: 'Dr. Alexander Bennett, Ph.D.',
                          departmentDoctor: 'Dermato-Genetics',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CusttomNavbar(),
    );
  }
}
