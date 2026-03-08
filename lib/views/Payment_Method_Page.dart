import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/add_card_page.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/radio_list_title.dart';

class PaymentMethodPage extends StatelessWidget {
  const PaymentMethodPage({super.key});
  static String id = 'PaymentMethodPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileAppBar(
                  nameProcess: 'Payment Method',
                  colorWidget: kprimaryColor,
                ),
                SizedBox(height: 40),
                Text(
                  'credit & debit card',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  child: ShowListRadio(),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, AddCardPage.id);
                  },
                  child: CustoomBottomFirstPage(
                    loginColorbottom: kprimaryColor,
                    bottomColorText: Colors.white,
                    nameBottom: 'Next',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
