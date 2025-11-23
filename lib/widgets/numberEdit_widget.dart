import 'package:flutter/material.dart';

class NumberEditWidget extends StatelessWidget {
  final String expression;
  final String displayText;

  const NumberEditWidget({
    Key? key,
    required this.expression,
    required this.displayText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final expressionFontSize = screenWidth * 0.05;
    final displayFontSize = screenWidth * 0.12;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 현재 입력 중인 수식 표시
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth * 0.88, // 패딩 고려
              maxHeight: displayFontSize * 2.5, // 최대 2.5줄
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                displayText,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: displayFontSize,
                  fontWeight: FontWeight.w300,
                ),
                maxLines: 2,
              ),
            ),
          ),
          SizedBox(height: 8),
          // 실시간 계산 결과 표시
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth * 0.88,
              maxHeight: expressionFontSize * 2.5,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                expression.isEmpty ? displayText : expression,
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: expressionFontSize,
                ),
                maxLines: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}