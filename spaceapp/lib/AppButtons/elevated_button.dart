import 'package:flutter/material.dart';
import 'package:spaceapp/AppColors/app_colors.dart';
import 'package:spaceapp/AppScreens/screen_one.dart';
import 'package:spaceapp/AppScreens/screen_two.dart';

// ignore: must_be_immutable
class ElevatedButtonSpace extends StatelessWidget {
  void Function()? onPressed;
  final String title;
  final bool showIcon;
  ElevatedButtonSpace({
    super.key,
    required this.onPressed,
    required this.title,
    this.showIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamedAndRemoveUntil(
          context,
          ScreenOne.route,
          (_) => false,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lightRedColor,
        elevation: 0,
        padding: EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
      ),

      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          if (showIcon == true)
            Icon(Icons.arrow_forward, color: AppColors.whiteColor),
        ],
      ),
    );
  }
}
