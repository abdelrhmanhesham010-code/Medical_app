import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/views/pay_now_page.dart';
import 'package:medical_app/widgets/card.dart';
import 'package:medical_app/widgets/custom_appBar2.dart';
import 'package:medical_app/widgets/custoom_bottom_first_page.dart';
import 'package:medical_app/widgets/email_textfield.dart';

class AddCardPage extends StatelessWidget {
  const AddCardPage({super.key});
  static String id = 'add_card';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: Column(
              children: [
                ProfileAppBar(
                  nameProcess: 'Add Card',
                  colorWidget: kprimaryColor,
                ),
                CardWidget(),
                SizedBox(height: 20),

                // NormalTextField(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NormalTextField(
                      hintTextField: 'John Doe',
                      titleOfTextField: 'Card holder name',
                    ),
                    NormalTextField(
                      hintTextField: '000 000 000 00',
                      titleOfTextField: 'card number',
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: NormalTextField(
                            hintTextField: '04/28',
                            titleOfTextField: 'Expiry Date',
                          ),
                        ),
                        Expanded(
                          child: NormalTextField(
                            hintTextField: 'CVV',
                            titleOfTextField: '000',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, PayNowPage.id);
                  },
                  child: CustoomBottomFirstPage(
                    loginColorbottom: kprimaryColor,
                    bottomColorText: Colors.white,
                    nameBottom: 'Save Card',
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
