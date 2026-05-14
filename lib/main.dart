import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BMIHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BMIHomePage extends StatefulWidget {
  const BMIHomePage({Key? key}) : super(key: key);

  @override
  State<BMIHomePage> createState() => _BMIHomePageState();
}

class _BMIHomePageState extends State<BMIHomePage> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  double? _bmiValue;
  String _message = "Enter details";

  void _calculateBMI() {
    final double? height = double.tryParse(_heightController.text);
    final double? weight = double.tryParse(_weightController.text);

    if (height == null || weight == null || height <= 0 || weight <= 0) {
      setState(() {
        _message = "Please enter valid numbers";
        _bmiValue = null;
      });
      return;
    }

    setState(() {
      // Formula: kg / m^2
      _bmiValue = weight / pow(height / 100, 2);
      if (_bmiValue! < 18.5) {
        _message = "Underweight";
      } else if (_bmiValue! < 25) {
        _message = "Normal";
      } else if (_bmiValue! < 30) {
        _message = "Overweight";
      } else {
        _message = "Obese";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Height (cm)',
                icon: Icon(Icons.trending_up),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                icon: Icon(Icons.line_weight),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calculateBMI,
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              child: const Text('Calculate'),
            ),
            const SizedBox(height: 30),
            Text(
              _bmiValue == null ? _message : "${_bmiValue!.toStringAsFixed(1)}",
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              _bmiValue == null ? "" : _message,
              style: const TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
