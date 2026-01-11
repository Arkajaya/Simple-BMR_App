import 'package:flutter/material.dart';

const activeCardColor = Color(0xFF1D1E33);
const inactiveCardColor = Color(0xFF111328);
const bottomContainerHeight = 60.0; // reduced for mobile
const bottomContainerColor = Color(0xFFEB1555);

enum Gender {
  male,
  female,
}

const labelTextStyle = TextStyle(
  fontSize: 18.0,
  color: Color(0xFF8D8E98),
);

const numberTextStyle = TextStyle(
  fontSize: 40.0, // slightly smaller for Android screens
  fontWeight: FontWeight.w900,
);

const bmiTextStyle = TextStyle(
  fontSize: 56, // reduced so it fits on smaller screens
  fontWeight: FontWeight.bold,
);
const buttonTextStyle = TextStyle(
  fontSize: 25,
  fontWeight: FontWeight.bold,
);

const resultTextStyle = TextStyle(
  color: Color(0xFF24D876),
  fontSize: 22,
  fontWeight: FontWeight.bold,
);

