import 'package:flutter/material.dart';
import 'package:spaceapp/AppColors/app_colors.dart';
import 'package:spaceapp/planetsClass/Planets.dart';

// ignore: must_be_immutable
class Planetdetails extends StatelessWidget {
  static const String route = 'planetdetails';
  Planet? planet;
  Planetdetails({super.key});

  @override
  Widget build(BuildContext context) {
    Size sizePlanet = MediaQuery.sizeOf(context);
    planet ??= ModalRoute.of(context)?.settings.arguments as Planet;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('lib/AppImages/Home.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Explore',
            style: TextStyle(fontWeight: FontWeight(700), fontSize: 24),
          ),
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.lightRedColor,
              ),
              child: Icon(Icons.arrow_back, color: AppColors.whiteColor),
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: .all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    planet?.title ?? '',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                  ),
                ),
                SizedBox(height: 9),
                Image.asset('assets/lib/AppImages/${planet?.pngImage}'),
                SizedBox(height: sizePlanet.height * 0.03),
                Text(
                  'About',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 9),
                Text(
                  planet?.about ?? '',
                  style: TextStyle(fontWeight: FontWeight(500), fontSize: 24),
                ),
                SizedBox(height: 15),
                if (planet?.name.toLowerCase() != 'sun')
                  Text(
                    'Distance from Sun (km):${planet?.distanceFromSunKm}',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                  ),
                SizedBox(height: 5),
                Text(
                  'Length of Day (hours):${planet?.lengthOfDayHours}',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 5),
                Text(
                  'Orbital Period (Earth years):${planet?.orbitalPeriodEarthYears}',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 5),
                Text(
                  'Radius (km):${planet?.radiusKm}',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 5),
                Text(
                  'Mass (kg):${planet?.massKg}',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 5),
                Text(
                  'Surface Area (km²) :${planet?.surfaceAreaKm2}',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 5),
                Text(
                  'Gravity (m/s²):${planet?.gravityMs2}',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
