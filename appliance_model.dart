import 'package:flutter/material.dart';

enum ApplianceType { Fan, AC, TV, Light }

class Appliance {
  String name;
  bool isOn;
  ApplianceType type;
  double speed; // Fan
  double temperature; // AC
  double brightness; // Light
  Color color; // Light

  Appliance({
    required this.name,
    required this.isOn,
    required this.type,
    this.speed = 0,
    this.temperature = 24,
    this.brightness = 1,
    this.color = Colors.white,
  });
}
