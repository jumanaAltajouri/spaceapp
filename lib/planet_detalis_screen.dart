import 'package:flutter/material.dart';
import 'package:spaceapp/app_theme.dart';

class PlanetDetailsScreen extends StatelessWidget {
  final String planetName;

  const PlanetDetailsScreen({super.key, required this.planetName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: AppBar(
        title: Text(planetName),
        backgroundColor: AppTheme.black,
      ),
      body: Center(
        child: Text(
          "Welcome to $planetName details screen ",
          style: AppTheme.titleLarge,
        ),
      ),
    );
  }
}
