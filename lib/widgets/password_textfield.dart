import 'package:flutter/material.dart';

class PasswordTextfield extends StatelessWidget {
  const PasswordTextfield({super.key, this.titleTextfield, this.hintTextField});

  final String? titleTextfield;
  final String? hintTextField;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            titleTextfield!,
            style: TextStyle(
              letterSpacing: 0,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.only(left: 7, top: 3),
            // alignment: Alignment.center,
            width: 350,
            height: 50,
            // padding: EdgeInsets.all(7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: Color(0xffecf1ff),
            ),
            child: TextField(
              obscureText: true,
              style: TextStyle(
                color: Color(0xff809CFF),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),

              decoration: InputDecoration(
                suffixIcon: Icon(Icons.visibility_off),
                focusColor: Color(0xff809cff),
                hintText: hintTextField,
                hintStyle: TextStyle(
                  color: Color(0xff809CFF),
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
