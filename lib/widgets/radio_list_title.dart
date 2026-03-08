import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_app/consts/color.dart';

enum PaymentMethod { card, applePay, payPal, googlePlay }

class ShowListRadio extends StatefulWidget {
  const ShowListRadio({super.key});

  @override
  State<ShowListRadio> createState() => _ShowListRadioState();
}

class _ShowListRadioState extends State<ShowListRadio> {
  PaymentMethod? chosePaymentMethod = PaymentMethod.card;
  @override
  Widget build(BuildContext context) {
    return RadioGroup(
      onChanged: (PaymentMethod? value) {
        setState(() {
          chosePaymentMethod = value;
        });
      },
      groupValue: chosePaymentMethod,
      child: Column(
        children: [
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffecf1ff),
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              controlAffinity: ListTileControlAffinity.trailing,
              activeColor: kprimaryColor,
              value: PaymentMethod.card,
              title: Text(
                'Add New Card',
                style: TextStyle(
                  color: Color(0xff809cff),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              secondary: Icon(Icons.payment, color: kprimaryColor),
            ),
          ),
          SizedBox(height: 10),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffecf1ff),
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              controlAffinity: ListTileControlAffinity.trailing,
              activeColor: kprimaryColor,
              value: PaymentMethod.googlePlay,
              title: Text(
                'Google Play',
                style: TextStyle(
                  color: Color(0xff809cff),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              secondary: Icon(
                FontAwesomeIcons.googlePlay,
                color: kprimaryColor,
              ),
            ),
          ),
          SizedBox(height: 10),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffecf1ff),
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              controlAffinity: ListTileControlAffinity.trailing,
              activeColor: kprimaryColor,
              value: PaymentMethod.applePay,
              title: Text(
                'Apple pay',
                style: TextStyle(
                  color: Color(0xff809cff),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              secondary: Icon(FontAwesomeIcons.applePay, color: kprimaryColor),
            ),
          ),
          SizedBox(height: 10),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffecf1ff),
              borderRadius: BorderRadius.circular(20),
            ),
            child: RadioListTile(
              controlAffinity: ListTileControlAffinity.trailing,
              activeColor: kprimaryColor,
              value: PaymentMethod.payPal,
              title: Text(
                'Paypal',
                style: TextStyle(
                  color: Color(0xff809cff),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              secondary: Icon(FontAwesomeIcons.paypal, color: kprimaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
