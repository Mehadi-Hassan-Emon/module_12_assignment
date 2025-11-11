import 'package:flutter/material.dart';
import 'package:assignment_module_12/widget/build_button.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _output = '0';
  String _input = '';
  String _operator = '';
  double num1 = 0;
  double num2 = 0;

  bool isDarkMode = true; 

  void buttonPress(String value) {
    setState(() {
      if (value == 'AC') {
        _output = '0';
        _input = '';
        _operator = '';
        num1 = 0;
        num2 = 0;
      } else if (value == '=') {
        num2 = double.tryParse(_input.split(_operator).last) ?? 0;
        if (_operator == '+') {
          _output = (num1 + num2).toString();
        } else if (_operator == '-') {
          _output = (num1 - num2).toString();
        } else if (_operator == '*') {
          _output = (num1 * num2).toString();
        } else if (_operator == '÷') {
          _output = num2 != 0 ? (num1 / num2).toString() : 'Error';
        }
      } else if (['+', '-', '*', '÷'].contains(value)) {
        num1 = double.tryParse(_input) ?? 0;
        _operator = value;
        _input += ' $value ';
      } else if (value == '.') {
        List<String> parts = _input.split(RegExp(r'[\+\-\*÷ ]'));
        String lastPart = parts.isNotEmpty ? parts.last : '';
        if (!lastPart.contains('.')) {
          _input += value;
        }
      } else {
        _input += value;
        _output = value;
      }
    });
  }

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final subTextColor = isDarkMode ? Colors.white70 : Colors.grey[800];

    return Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          title: Text(
            'Calculator',
            style: TextStyle(color: textColor),
          ),
          actions: [
            IconButton(
              icon: Icon(
                isDarkMode ? Icons.wb_sunny_outlined : Icons.nightlight_round,
                color: isDarkMode ? Colors.yellow : Colors.blueGrey,
              ),
              onPressed: toggleTheme,
            ),
          ],
        ),
        body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    alignment: Alignment.bottomRight,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _input,
                          style: TextStyle(
                            fontSize: 28,
                            color: subTextColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _output,
                          style: TextStyle(
                            fontSize: 60,
                            color: textColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Calculator Button
                Row(
                  children: [
                    Buildbutton(onclick: () => buttonPress('7'), text: '7'),
                    Buildbutton(onclick: () => buttonPress('8'), text: '8'),
                    Buildbutton(onclick: () => buttonPress('9'), text: '9'),
                    Buildbutton(
                        onclick: () => buttonPress('÷'),
                        text: '÷',
                        color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    Buildbutton(onclick: () => buttonPress('4'), text: '4'),
                    Buildbutton(onclick: () => buttonPress('5'), text: '5'),
                    Buildbutton(onclick: () => buttonPress('6'), text: '6'),
                    Buildbutton(
                        onclick: () => buttonPress('*'),
                        text: '*',
                        color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    Buildbutton(onclick: () => buttonPress('1'), text: '1'),
                    Buildbutton(onclick: () => buttonPress('2'), text: '2'),
                    Buildbutton(onclick: () => buttonPress('3'), text: '3'),
                    Buildbutton(
                        onclick: () => buttonPress('-'),
                        text: '-',
                        color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    Buildbutton(onclick: () => buttonPress('AC'), text: 'AC'),
                    Buildbutton(onclick: () => buttonPress('0'), text: '0'),
                    Buildbutton(onclick: () => buttonPress('.'), text: '.'),
                    Buildbutton(
                        onclick: () => buttonPress('+'),
                        text: '+',
                        color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Buildbutton(
                        onclick: () => buttonPress('='),
                        text: '=',
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            ),
        );
    }
}



