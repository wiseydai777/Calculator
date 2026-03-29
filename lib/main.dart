import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String input = '';
  String result = '';

  // Handle button presses
  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        input = '';
        result = '';
      } else if (buttonText == '=') {
        try {
          result = calculate(input);
        } catch (e) {
          result = 'Error';
        }
      } else {
        input += buttonText;
      }
    });
  }

  String calculate(String input) {
    // Replace × and ÷ with * and /
    input = input.replaceAll('×', '*');
    input = input.replaceAll('÷', '/');

   
    double res = 0;
    List<String> numbers = [];
    List<String> operators = [];
    String num = '';

    for (int i = 0; i < input.length; i++) {
      String ch = input[i];
      if ('0123456789.'.contains(ch)) {
        num += ch;
      } else {
        numbers.add(num);
        operators.add(ch);
        num = '';
      }
    }
    numbers.add(num);

    res = double.parse(numbers[0]);
    for (int i = 0; i < operators.length; i++) {
      double nextNum = double.parse(numbers[i + 1]);
      switch (operators[i]) {
        case '+':
          res += nextNum;
          break;
        case '-':
          res -= nextNum;
          break;
        case '*':
          res *= nextNum;
          break;
        case '/':
          res /= nextNum;
          break;
      }
    }
    return res.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: [
          // Display
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(input, style: const TextStyle(fontSize: 32)),
                  const SizedBox(height: 8),
                  Text(result, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),

          // Buttons
          Expanded(
            flex: 2,
            child: Container(
              color: const Color.fromRGBO(220, 26, 26, 1),
              child: Column(
                children: [
                  buildButtonRow(['7', '8', '9', '÷']),
                  buildButtonRow(['4', '5', '6', '×']),
                  buildButtonRow(['1', '2', '3', '-']),
                  buildButtonRow(['C', '0', '=', '+']),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper to build a row of buttons
  Widget buildButtonRow(List<String> buttons) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons.map((text) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: ElevatedButton(
                onPressed: () => buttonPressed(text),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isOperator(text) ? const Color.fromARGB(255, 0, 0, 255) : Colors.white,
                  foregroundColor: isOperator(text) ? Colors.white : Colors.black,
                  textStyle: const TextStyle(fontSize: 24),
                ),
                child: Text(text),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  bool isOperator(String x) {
    return ['+', '-', '×', '÷', '='].contains(x);
  }
}
