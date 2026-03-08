import 'package:flutter/material.dart';
import 'package:medical_app/consts/color.dart';
import 'package:medical_app/widgets/custom_small_icon.dart';

class ItemProfilePage extends StatelessWidget {
  const ItemProfilePage({
    super.key,
    required this.nName,
    required this.colorOfArrow,
    required this.nameOfArrow,
    required this.nameOfIcon,
    this.ontab,
  });
  final String nName;
  final Color colorOfArrow;
  final IconData nameOfArrow;
  final IconData nameOfIcon;
  final void Function()? ontab;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        onTap: ontab,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: SmallIcon(
                () {},
                sMIcon: nameOfIcon,
                colorContainer: k2primaryColor,
              ),
            ),
            Text(
              nName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            Spacer(),
            Icon(nameOfArrow, size: 30, color: colorOfArrow),
          ],
        ),
      ),
    );
  }
}
