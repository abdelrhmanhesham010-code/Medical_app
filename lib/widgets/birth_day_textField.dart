import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medical_app/consts/color.dart';

class BirthDayTextField extends StatefulWidget {
  const BirthDayTextField({super.key});

  @override
  State<BirthDayTextField> createState() => _BirthDayTextFieldState();
}

class _BirthDayTextFieldState extends State<BirthDayTextField> {
  TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'Date Of Birth',
            style: TextStyle(
              letterSpacing: 0,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(left: 20),
          padding: EdgeInsets.only(left: 7),
          alignment: Alignment.centerLeft,
          width: 320,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            color: Color(0xffecf1ff),
          ),
          child: TextFormField(
            onTap: () => selectDate(context),
            controller: textEditingController,
            readOnly: true,
            style: TextStyle(
              color: Color(0xff809CFF),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),

            decoration: InputDecoration(
              focusColor: Color(0xff809cff),

              hintText: 'DD/MM/YYYY',
              hintStyle: TextStyle(
                color: kprimaryColor,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> selectDate(context) async {
    DateTime? pcicker = await showDatePicker(
      context: context,
      // initialDate: DateTime.now().subtract(Duration(days: 6570)),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (pcicker != null) {
      setState(() {
        textEditingController.text = DateFormat('dd-M-yyyy').format(pcicker);
      });
    }
  }
}
