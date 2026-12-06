import 'package:flutter/material.dart';
import 'package:spaceapp/AppButtons/elevated_button.dart';
import 'package:spaceapp/AppColors/app_colors.dart';
import 'package:spaceapp/AppScreens/screen_one.dart';
import 'package:spaceapp/planetsClass/Planets.dart';
import 'package:spaceapp/planetsClass/planetDetails.dart';

class ScreenTwo extends StatefulWidget {
  static const String route = '/Home';
  const ScreenTwo({super.key});

  @override
  State<ScreenTwo> createState() => _ScreenTwoState();
}

int currentIndex = 0;
PageController controller = PageController();

class _ScreenTwoState extends State<ScreenTwo> {
  @override
  Widget build(BuildContext context) {
    Size screen2Size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Stack(
        children: [
          Container(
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
                centerTitle: true,
              ),
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Text(
                        'Which Planet do you like to explore?',
                        style: TextStyle(
                          fontWeight: FontWeight(700),
                          fontSize: 24,
                        ),
                      ),
                    ),
                    SizedBox(height: screen2Size.height * 0.05),
                    Expanded(
                      child: PageView.builder(
                        controller: controller,
                        onPageChanged: (index) {
                          setState(() {
                            currentIndex = index;
                          });
                        },
                        itemBuilder: (_, index) => Image.asset(
                          'lib/AppImages/ ${Planet.planets[index].pngImage}',
                        ),
                      ),
                    ),
                    SizedBox(height: screen2Size.height * 0.05),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.lightRedColor,
                          ),
                          child: IconButton(
                            onPressed: () {
                              prevu();
                            },
                            icon: Icon(
                              Icons.arrow_back,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                        Text(
                          Planet.planets[currentIndex].name,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight(500),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.lightRedColor,
                          ),
                          child: IconButton(
                            onPressed: () {
                              nextPlanet();
                            },
                            icon: Icon(
                              Icons.arrow_forward,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    ElevatedButtonSpace(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          Planetdetails.route,
                          arguments: Planet.planets[currentIndex],
                        );
                      },
                      title: 'Explore ${Planet.planets[currentIndex].name}',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void nextPlanet() {
    if (currentIndex == Planet.planets.length - 1) {
      return;
    }
    controller.nextPage(
      duration: Duration(microseconds: 500),
      curve: Curves.easeIn,
    );
  }

  void prevu() {
    if (currentIndex == 0) {
      return;
    }
    controller.previousPage(
      duration: Duration(microseconds: 500),
      curve: Curves.easeIn,
    );
  }
}
