import 'package:flutter/material.dart';
import 'package:spaceapp/app_theme.dart';
import 'package:spaceapp/planet_detalis_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> planets = [
    {"name": "earth", "image": "assets/images/earth.png"},
    {"name": "mercury", "image": "assets/images/mercury.png"},
    {"name": "mars", "image": "assets/images/mars.png"},
    {"name": "uranus", "image": "assets/images/uranus.png"},
    {"name": "venus", "image": "assets/images/venus.png"},
    {"name": "sun", "image": "assets/images/sun.png"},
    {"name": "saturn", "image": "assets/images/saturn.png"},
    {"name": "neptune", "image": "assets/images/neptune.png"},
    {"name": "jupiter", "image": "assets/images/jupiter.png"},
  ];
  void _goToPage(int index) {
    if (index >= 0 && index < planets.length) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: Column(
        children: [
          // ===== TOP HEADER =====
          Stack(
            children: [
              SizedBox(
                height: 220,
                width: double.infinity,
                child: Image.asset(
                  "assets/images/space_bg.png",
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                height: 220,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withAlpha(70),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 40,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Explore",
                    style: AppTheme.titleLarge.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Spacer(),
              Positioned(
                bottom: 30,
                left: 16,
                child: Text(
                  "Which planet\nwould you like to explore?",
                  style: AppTheme.titleLarge.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

           SizedBox(height: 16),

          // ===== PLANET VIEW ====
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemCount: planets.length,
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Planet Image Bigger
                    Image.asset(
                      planets[index]["image"]!,
                      height: 400,
                    ),
                   SizedBox(height: 24),

                    // Planet Name + Arrows
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left Arrow
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: const CircleBorder(),
                            backgroundColor: AppTheme.red,
                            foregroundColor: AppTheme.white,
                            padding:  EdgeInsets.all(10),
                          ),
                          onPressed: () => _goToPage(_currentPage - 1),
                          child:  Icon(Icons.arrow_left, size: 28),
                        ),

                         SizedBox(width: 12),

                        // Planet Name
                        Text(
                          planets[index]["name"]!,
                          style: AppTheme.titleLarge.copyWith(fontSize: 24),
                        ),

                         SizedBox(width: 12),

                        // Right Arrow
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape:  CircleBorder(),
                            backgroundColor: AppTheme.red,
                            foregroundColor: AppTheme.white,
                            padding:  EdgeInsets.all(10),
                          ),
                          onPressed: () => _goToPage(_currentPage + 1),
                          child:  Icon(Icons.arrow_right, size: 28),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),

          // ===== BOTTOM FULL-WIDTH BUTTON =====
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
  child: SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlanetDetailsScreen(
              planetName: planets[_currentPage]["name"]!,
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // يخلي الاسم يسار والسهم يمين
        children: [
          Text(
            "Explore ${planets[_currentPage]["name"]!}",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const Icon(Icons.arrow_forward, size: 22),
        ],
      ),
    ),
  ),
),
        ],
    ),
    );
  }
}
