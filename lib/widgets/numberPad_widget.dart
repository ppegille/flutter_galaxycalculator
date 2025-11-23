import 'package:flutter/material.dart';

class NumberPadWidget extends StatelessWidget {
  final Function(String) onButtonPressed;

  const NumberPadWidget({
    Key? key,
    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 화면 크기 가져오기
    final screenWidth = MediaQuery.of(context).size.width;

    // 화면 크기에 따라 버튼 크기 조정
    final buttonSize = screenWidth / 4.5;
    final fontSize = buttonSize / 2.5;

    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.02), // 화면 대비 2% 패딩
      child: GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        mainAxisSpacing: screenWidth * 0.02,
        crossAxisSpacing: screenWidth * 0.02,
        childAspectRatio: 1.0, // 정사각형 유지
        children: [
          _buildButton('C', fontSize, isRed: true),
          _buildButton('()', fontSize),
          _buildButton('%', fontSize),
          _buildButton('÷', fontSize, isGreen: true),

          _buildButton('7', fontSize),
          _buildButton('8', fontSize),
          _buildButton('9', fontSize),
          _buildButton('×', fontSize, isGreen: true),

          _buildButton('4', fontSize),
          _buildButton('5', fontSize),
          _buildButton('6', fontSize),
          _buildButton('-', fontSize, isGreen: true),

          _buildButton('1', fontSize),
          _buildButton('2', fontSize),
          _buildButton('3', fontSize),
          _buildButton('+', fontSize, isGreen: true),

          _buildButton('+/-', fontSize),
          _buildButton('0', fontSize),
          _buildButton('.', fontSize),
          _buildButton('=', fontSize, isGreen: true, isEquals: true),
        ],
      ),
    );
  }

  Widget _buildButton(
      String text,
      double fontSize, {
        bool isRed = false,
        bool isGreen = false,
        bool isEquals = false,
      }) {
    Color buttonColor = Colors.grey[850]!;
    Color textColor = Colors.white;

    if (isRed) {
      textColor = Colors.red;
    } else if (isGreen && !isEquals) {
      textColor = Colors.lightGreenAccent;
    } else if (isEquals) {
      buttonColor = Colors.lightGreenAccent;
      textColor = Colors.black;
    }

    return Material(
      color: buttonColor,
      shape: CircleBorder(),
      child: InkWell(
        onTap: () => onButtonPressed(text),
        customBorder: CircleBorder(),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize, // 반응형 폰트 크기
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}