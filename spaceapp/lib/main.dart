import 'package:flutter/material.dart';
import 'package:spaceapp/AppScreens/screen_one.dart';
import 'package:spaceapp/AppScreens/screen_two.dart';
import 'package:spaceapp/planetsClass/planetDetails.dart';

void main() {
  runApp(const Space());
}

class Space extends StatelessWidget {
  const Space({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      initialRoute: ScreenOne.route,
      routes: {
        ScreenOne.route: (context) => ScreenOne(),
        ScreenTwo.route: (context) => ScreenTwo(),
        Planetdetails.route: (context) => Planetdetails(),
      },
    );
  }
}
