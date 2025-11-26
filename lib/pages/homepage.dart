// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> buttons = [
    'C',
    'DEL',
    '%',
    '/',
    '7',
    '8',
    '9',
    'x',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '0',
    '.',
    'ANS',
    '=',
  ];
  String input = '';
  String answer = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Calculator',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: _buildUI(),
    );
  }

Color myBackgroudColor(String x) {
    if (x == 'C' || x == 'DEL') {
      return Colors.red;
    } else if (x == '/' || x == 'x' || x == '-' || x == '+' || x == '=' || x == '%') {
      return Colors.blue;
    } else {
      return Colors.white;
    }
  }

  Widget _buildUI() {
    return Column(
      children: [
        Expanded(
          flex: 2,
          child: Container(
            margin: const EdgeInsets.all(5),
            width: double.infinity,
            child: Text(
              input,
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),
        ),

        Expanded(
          flex: 2,
          child: Container(
            margin: const EdgeInsets.all(5),
            width: double.infinity,
            child: Text(
              answer,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
        ),

        GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4), itemBuilder: (context, index) {
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: myBackgroudColor(buttons[index]),
              shadowColor: Colors.black,
              surfaceTintColor: Colors.grey,
              overlayColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: Colors.black12,
                  width: 1,
                ),
              ),
            ),
            onPressed: () {
              if (buttons[index] == 'C') {
                setState(() {
                  input = '';
                  answer = '';
                });
              } else if (buttons[index] == 'DEL') {
                setState(() {
                  input = input.isNotEmpty ? input.substring(0, input.length - 1) : '';
                });
              } else if(buttons[index] == 'ANS') {
                setState(() {
                  input = answer;
                  answer = '';
                });
              } else if (buttons[index] == '%' || buttons[index] == '/' || buttons[index] == 'x' || buttons[index] == '-' || buttons[index] == '+') {
                if (input.endsWith('%') || input.endsWith('/') || input.endsWith('x') || input.endsWith('-') || input.endsWith('+')) {
                  // Prevent adding two operators in a row
                  null;
                } else {
                setState(() {
                  input += buttons[index];
                });
                }

              }else if (buttons[index] == '=') {
                Expression exp = Parser().parse(input);
                double result = exp.evaluate(EvaluationType.REAL, ContextModel());
                setState(() {
                  answer = result.toString();
                });
              } else {
                setState(() {
                  input += buttons[index];
                });
              }
            },
            child: Text(buttons[index], style: TextStyle(color: Colors.black, fontSize: 26),),
          );
        }, itemCount: buttons.length, shrinkWrap: true,),
      ],
    );
  }
}
