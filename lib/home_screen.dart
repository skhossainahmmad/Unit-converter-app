import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/converter_provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConverterProvider>(context);

    List<String> units;

    if (provider.type == ConversionType.length) {
      units = ['Meter', 'Kilometer', 'Centimeter'];
    } else if (provider.type == ConversionType.weight) {
      units = ['Kilogram', 'Gram', 'Pound'];
    } else {
      units = ['Celsius', 'Fahrenheit', 'Kelvin'];
    }

    return Scaffold(
      appBar: AppBar(title: Text("Unit Converter")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔘 Tabs
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _tab(context, "Length", ConversionType.length),
                _tab(context, "Weight", ConversionType.weight),
                _tab(context, "Temp", ConversionType.temperature),
              ],
            ),

            SizedBox(height: 20),

            // 🔢 Input
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter Value"),
              onChanged: provider.setInput,
            ),

            SizedBox(height: 20),

            // 🔽 From
            DropdownButton<String>(
              value: provider.fromUnit,
              isExpanded: true,
              items: units.map((unit) {
                return DropdownMenuItem(value: unit, child: Text(unit));
              }).toList(),
              onChanged: (val) => provider.setFromUnit(val!),
            ),

            SizedBox(height: 10),

            // 🔁 Swap Button
            IconButton(
              icon: Icon(Icons.swap_vert, size: 30),
              onPressed: provider.swapUnits,
            ),

            // 🔽 To
            DropdownButton<String>(
              value: provider.toUnit,
              isExpanded: true,
              items: units.map((unit) {
                return DropdownMenuItem(value: unit, child: Text(unit));
              }).toList(),
              onChanged: (val) => provider.setToUnit(val!),
            ),

            SizedBox(height: 30),

            // 📊 Result
            Text(
              "Result: ${provider.result.toStringAsFixed(3)} ${provider.toUnit}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, String title, ConversionType type) {
    final provider = Provider.of<ConverterProvider>(context);

    return ElevatedButton(
      onPressed: () => provider.setType(type),
      child: Text(title),
    );
  }
}