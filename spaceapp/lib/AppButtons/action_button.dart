import 'package:flutter/material.dart';
import 'package:spaceapp/AppColors/app_colors.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    Size button2 = MediaQuery.sizeOf(context);
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lightRedColor,
        foregroundColor: AppColors.whiteColor,
        iconSize: 22,
        shape: CircleBorder(),
        fixedSize: Size(button2 as double,button2 as double),
        padding: EdgeInsets.all(5),
      ),
      child: Icon(Icons.arrow_forward),
    );
  }
}
