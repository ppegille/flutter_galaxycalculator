import 'package:flutter/material.dart';
import '../widgets/iconButtons_widget.dart';
import '../widgets/numberPad_widget.dart';
import '../widgets/numberEdit_widget.dart';
import '../utils/calculator_logic.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CalculatorLogic _calculator = CalculatorLogic();

  void onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _calculator.clear();
      } else if (value == '=') {
        _calculator.calculate();
      } else if (['+', '-', '×', '÷'].contains(value)) {
        _calculator.handleOperator(value);
      } else if (value == '%') {
        _calculator.handlePercent();
      } else if (value == '()') {
        _calculator.handleParentheses();  // 괄호 처리 추가!
      } else if (value == '.') {
        _calculator.handleDecimal();
      } else if (value == '+/-') {
        _calculator.handlePlusMinus();
      } else {
        _calculator.handleNumber(value);
      }
    });
  }

  void onBackspacePressed() {
    setState(() {
      _calculator.handleBackspace();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // 결과 표시 영역
            Expanded(
              child: NumberEditWidget(
                expression: _calculator.expression,
                displayText: _calculator.displayText,
              ),
            ),

            // 아이콘 버튼들
            IconButtonsWidget(
              onBackspacePressed: onBackspacePressed,
            ),

            // 숫자 패드
            NumberPadWidget(
              onButtonPressed: onButtonPressed,
            ),
          ],
        ),
      ),
    );
  }
}