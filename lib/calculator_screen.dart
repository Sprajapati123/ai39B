import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add number")),
      body: ListView(
        children: [
          TextFormField(controller: num1,key: Key("num1"),),
          TextFormField(controller: num2,key: Key("num2"),),
          ElevatedButton(
            key: Key("btn"),
            onPressed: () {
              int sum = int.parse(num1.text) + int.parse(num2.text);
              setState(() {
                result = "sum is $sum";
              });
            },
            child: Text("Add"),
          ),

          result.isEmpty ? SizedBox() : Text(result),
        ],
      ),
    );
  }
}
