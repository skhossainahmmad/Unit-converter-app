import 'package:flutter/material.dart';

enum ConversionType { length, weight, temperature }

class ConverterProvider extends ChangeNotifier {
  double inputValue = 0;
  String fromUnit = 'Meter';
  String toUnit = 'Kilometer';
  ConversionType type = ConversionType.length;
  double result = 0;

  void setInput(String value) {
    inputValue = double.tryParse(value) ?? 0;
    convert();
  }

  void setFromUnit(String unit) {
    fromUnit = unit;
    convert();
  }

  void setToUnit(String unit) {
    toUnit = unit;
    convert();
  }

  void setType(ConversionType newType) {
    type = newType;

    // Reset default units
    if (type == ConversionType.length) {
      fromUnit = 'Meter';
      toUnit = 'Kilometer';
    } else if (type == ConversionType.weight) {
      fromUnit = 'Kilogram';
      toUnit = 'Gram';
    } else {
      fromUnit = 'Celsius';
      toUnit = 'Fahrenheit';
    }

    convert();
  }

  void swapUnits() {
    final temp = fromUnit;
    fromUnit = toUnit;
    toUnit = temp;
    convert();
  }

  void convert() {
    switch (type) {
      case ConversionType.length:
        result = _convertLength(inputValue, fromUnit, toUnit);
        break;
      case ConversionType.weight:
        result = _convertWeight(inputValue, fromUnit, toUnit);
        break;
      case ConversionType.temperature:
        result = _convertTemperature(inputValue, fromUnit, toUnit);
        break;
    }
    notifyListeners();
  }

  // ---------------- LENGTH ----------------
  double _convertLength(double value, String from, String to) {
    Map<String, double> units = {
      'Meter': 1,
      'Kilometer': 1000,
      'Centimeter': 0.01,
    };

    return value * units[from]! / units[to]!;
  }

  // ---------------- WEIGHT ----------------
  double _convertWeight(double value, String from, String to) {
    Map<String, double> units = {
      'Kilogram': 1,
      'Gram': 0.001,
      'Pound': 0.453592,
    };

    return value * units[from]! / units[to]!;
  }

  // ---------------- TEMPERATURE ----------------
  double _convertTemperature(double value, String from, String to) {
    if (from == to) return value;

    // Convert to Celsius first
    double celsius;
    if (from == 'Celsius') {
      celsius = value;
    } else if (from == 'Fahrenheit') {
      celsius = (value - 32) * 5 / 9;
    } else {
      celsius = value - 273.15;
    }

    // Convert from Celsius to target
    if (to == 'Celsius') return celsius;
    if (to == 'Fahrenheit') return (celsius * 9 / 5) + 32;
    return celsius + 273.15;
  }
}