import 'package:flutter/material.dart';
import 'package:medical_app/views/HelpCenterContactUsPage.dart';
import 'package:medical_app/views/Myprofile_page.dart';
import 'package:medical_app/views/PasswordManagerPage.dart';
import 'package:medical_app/views/Payment_Method_Page.dart';
import 'package:medical_app/views/Privacy_Policy.dart';
import 'package:medical_app/views/add_card_page.dart';
import 'package:medical_app/views/congratulation_page.dart';
import 'package:medical_app/views/doctor_info.dart';
import 'package:medical_app/views/doctors_page.dart';
import 'package:medical_app/views/favorite_page.dart';
import 'package:medical_app/views/favorite_services_page.dart';
import 'package:medical_app/views/female_page.dart';
import 'package:medical_app/views/help_page.dart';
import 'package:medical_app/views/home_page.dart';
import 'package:medical_app/views/login_page.dart';
import 'package:medical_app/views/male_page.dart';
import 'package:medical_app/views/notification_page.dart';
import 'package:medical_app/views/notification_setting_page.dart';
import 'package:medical_app/views/pay_now_page.dart';
import 'package:medical_app/views/profile_page.dart';
import 'package:medical_app/views/rating_page.dart';
import 'package:medical_app/views/set_password_page.dart';
import 'package:medical_app/views/setting_page.dart';
import 'package:medical_app/views/sign_up_page.dart';
import 'package:medical_app/views/splash_page.dart';

void main() {
  runApp(MedicalApp());
}

class MedicalApp extends StatelessWidget {
  const MedicalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'Montserrat'),
      routes: {
        LoginPage.id: (context) => LoginPage(),
        SignUpPage.id: (context) => SignUpPage(),
        SetPasswordPage.id: (context) => SetPasswordPage(),
        HomePage.id: (context) => HomePage(),
        DoctorsPage.id: (context) => DoctorsPage(),
        DoctorInfo.id: (context) => DoctorInfo(),
        RatingPage.id: (context) => RatingPage(),
        FavoritePage.id: (context) => FavoritePage(),
        MalePage.id: (context) => MalePage(),
        FemalePage.id: (context) => FemalePage(),
        FavoriteServicesPage.id: (context) => FavoriteServicesPage(),
        MyProfilePage.id: (context) => MyProfilePage(),
        ProfilePage.id: (context) => ProfilePage(),
        SettingPage.id: (context) => SettingPage(),
        NotificationSettingPage.id: (context) => NotificationSettingPage(),
        PasswordManagerPage.id: (context) => PasswordManagerPage(),
        PrivacyPolicyPage.id: (context) => PrivacyPolicyPage(),
        HelpPage.id: (context) => HelpPage(),
        HelpCenterContactUsPage.id: (context) => HelpCenterContactUsPage(),
        PaymentMethodPage.id: (context) => PaymentMethodPage(),
        AddCardPage.id: (context) => AddCardPage(),
        PayNowPage.id: (context) => PayNowPage(),
        CongratulationPage.id: (context) => CongratulationPage(),
        NotificationPage.id: (context) => NotificationPage(),
      },
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
