import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: Calculator()));

class Calculator extends StatefulWidget {

  @override
  State<Calculator> createState() => _CalculatorState();
}
class _CalculatorState extends State<Calculator> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  String answer = "";
  void calculate(String op) {
    double a = double.parse(num1.text);
    double b = double.parse(num2.text);
    setState(() {
      if (op == '+') {
        answer = (a + b).toString();
      } else if (op == '-') {
        answer = (a - b).toString();
      } else if (op == '*') {
        answer = (a * b).toString();
      } else {
        answer = (a / b).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple Calculator")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter First Number"),
            ),
            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter Second Number"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => calculate('+'), child: Text('+')),
                ElevatedButton(onPressed: () => calculate('-'), child: Text('-')),
                ElevatedButton(onPressed: () => calculate('*'), child: Text('*')),
                ElevatedButton(onPressed: () => calculate('/'), child: Text('/')),
              ],
            ),
            Text("Answer: $answer"),
          ],
        ),
      ),
    );
  }
}
