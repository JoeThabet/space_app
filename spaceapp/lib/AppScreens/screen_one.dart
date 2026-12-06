import 'package:flutter/material.dart';
import 'package:spaceapp/AppButtons/elevated_button.dart';
import 'package:spaceapp/AppColors/app_colors.dart';
import 'package:spaceapp/AppScreens/screen_two.dart';

class ScreenOne extends StatelessWidget {
  static const String route = 'Login';
  const ScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.sizeOf(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image(
                  height: screenSize.height,
                  width: screenSize.width,
                  image: AssetImage('lib/AppImages/halfPloto.png'),
                  fit: BoxFit.fitWidth,
                  alignment: AlignmentGeometry.centerLeft,
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Explore \n The \n Universe',
                  textAlign: .left,
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 45,
                    color: AppColors.whiteColor,
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: screenSize.height * 0.07,
                  width: screenSize.width * 0.95,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 2,
                    ),
                    child: ElevatedButtonSpace(
                      title: 'Explore',
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          ScreenTwo.route,
                          (_) => false,
                        );
                      },
                      showIcon: true,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
