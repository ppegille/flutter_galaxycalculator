class CalculatorLogic {
  String displayText = '0';
  String expression = '';  // 실시간 계산 결과
  int openParenthesesCount = 0;  // 열린 괄호 개수

  void handleNumber(String num) {
    if (displayText == '0') {
      displayText = num;
    } else {
      displayText += num;
    }
    _calculateRealtime();
  }

  void handleOperator(String op) {
    // displayText에 연산자 추가
    if (!displayText.endsWith(' ')) {
      displayText += ' ' + op + ' ';
    } else {
      // 이미 연산자가 있으면 교체
      displayText = displayText.substring(0, displayText.length - 3) + ' ' + op + ' ';
    }
    _calculateRealtime();
  }

  void handleParentheses() {
    // 마지막 문자 확인
    String lastChar = displayText.isNotEmpty ? displayText[displayText.length - 1] : '';

    // 숫자나 닫는 괄호 뒤에는 닫는 괄호
    if (openParenthesesCount > 0 &&
        (RegExp(r'[0-9)]').hasMatch(lastChar))) {
      displayText += ')';
      openParenthesesCount--;
    }
    // 그 외에는 여는 괄호
    else {
      if (displayText == '0') {
        displayText = '(';
      } else if (lastChar == ' ' || lastChar == '(') {
        displayText += '(';
      } else {
        displayText += ' × (';
      }
      openParenthesesCount++;
    }
    _calculateRealtime();
  }

  void handleBackspace() {
    if (displayText.length > 1) {
      String removedChar = displayText[displayText.length - 1];

      // 괄호 개수 업데이트
      if (removedChar == '(') {
        openParenthesesCount--;
      } else if (removedChar == ')') {
        openParenthesesCount++;
      }

      displayText = displayText.substring(0, displayText.length - 1);
    } else {
      displayText = '0';
      openParenthesesCount = 0;
    }
    _calculateRealtime();
  }

  void handleDecimal() {
    // 현재 입력 중인 숫자에 소수점이 없는지 확인
    List<String> parts = displayText.split(RegExp(r'\s+'));
    String lastPart = parts.isNotEmpty ? parts.last : '';

    if (!lastPart.contains('.')) {
      if (displayText.endsWith(' ')) {
        displayText += '0.';
      } else {
        displayText += '.';
      }
    }
    _calculateRealtime();
  }

  void handlePercent() {
    // 마지막 숫자를 백분율로 변환
    List<String> parts = displayText.split(RegExp(r'\s+'));
    if (parts.isNotEmpty && parts.last.isNotEmpty) {
      try {
        double value = double.parse(parts.last);
        value = value / 100;
        String newValue = value.toString();

        // displayText의 마지막 숫자 부분을 교체
        int lastIndex = displayText.lastIndexOf(parts.last);
        displayText = displayText.substring(0, lastIndex) + newValue;
        _calculateRealtime();
      } catch (e) {
        // 파싱 오류 무시
      }
    }
  }

  void handlePlusMinus() {
    // 마지막 숫자의 부호 변경
    List<String> parts = displayText.split(RegExp(r'\s+'));
    if (parts.isNotEmpty && parts.last.isNotEmpty) {
      String lastPart = parts.last;
      String newValue;

      if (lastPart.startsWith('-')) {
        newValue = lastPart.substring(1);
      } else {
        newValue = '-' + lastPart;
      }

      int lastIndex = displayText.lastIndexOf(lastPart);
      displayText = displayText.substring(0, lastIndex) + newValue;
      _calculateRealtime();
    }
  }

  void clear() {
    displayText = '0';
    expression = '';
    openParenthesesCount = 0;
  }

  // 실시간으로 계산 결과를 expression에 표시
  void _calculateRealtime() {
    try {
      // 괄호가 완성되지 않았으면 계산 안 함
      if (openParenthesesCount > 0) {
        expression = '';
        return;
      }

      // 수식 평가
      double result = _evaluateExpression(displayText);

      // 결과를 expression에 저장
      if (result == result.toInt()) {
        expression = result.toInt().toString();
      } else {
        expression = result.toStringAsFixed(6).replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '');
      }
    } catch (e) {
      // 파싱 오류 시 expression 비우기
      expression = '';
    }
  }

  // 수식 평가 함수
  double _evaluateExpression(String expr) {
    // 공백 제거
    expr = expr.replaceAll(' ', '');

    // 괄호 처리
    while (expr.contains('(')) {
      int closeIndex = expr.indexOf(')');
      int openIndex = expr.lastIndexOf('(', closeIndex);

      if (openIndex == -1 || closeIndex == -1) break;

      String subExpr = expr.substring(openIndex + 1, closeIndex);
      double subResult = _evaluateExpression(subExpr);
      expr = expr.substring(0, openIndex) + subResult.toString() + expr.substring(closeIndex + 1);
    }

    // 곱셈과 나눗셈 먼저 처리
    expr = _processMultiplicationDivision(expr);

    // 덧셈과 뺄셈 처리
    return _processAdditionSubtraction(expr);
  }

  // 곱셈과 나눗셈 처리
  String _processMultiplicationDivision(String expr) {
    List<String> tokens = _tokenize(expr);

    for (int i = 0; i < tokens.length; i++) {
      if (tokens[i] == '×' || tokens[i] == '÷') {
        double left = double.parse(tokens[i - 1]);
        double right = double.parse(tokens[i + 1]);
        double result;

        if (tokens[i] == '×') {
          result = left * right;
        } else {
          result = right != 0 ? left / right : 0;
        }

        tokens[i - 1] = result.toString();
        tokens.removeAt(i);
        tokens.removeAt(i);
        i--;
      }
    }

    return tokens.join('');
  }

  // 덧셈과 뺄셈 처리
  double _processAdditionSubtraction(String expr) {
    List<String> tokens = _tokenize(expr);

    double result = double.parse(tokens[0]);

    for (int i = 1; i < tokens.length; i += 2) {
      String operator = tokens[i];
      double operand = double.parse(tokens[i + 1]);

      if (operator == '+') {
        result += operand;
      } else if (operator == '-') {
        result -= operand;
      }
    }

    return result;
  }

  // 수식을 토큰으로 분리
  List<String> _tokenize(String expr) {
    List<String> tokens = [];
    String currentNumber = '';

    for (int i = 0; i < expr.length; i++) {
      String char = expr[i];

      if (char == '+' || char == '-' || char == '×' || char == '÷') {
        if (currentNumber.isNotEmpty) {
          tokens.add(currentNumber);
          currentNumber = '';
        }
        tokens.add(char);
      } else {
        currentNumber += char;
      }
    }

    if (currentNumber.isNotEmpty) {
      tokens.add(currentNumber);
    }

    return tokens;
  }

  // '=' 버튼 클릭 시: expression 값을 displayText로 이동
  void calculate() {
    if (expression.isNotEmpty) {
      displayText = expression;
      expression = '';
      openParenthesesCount = 0;
    }
  }
}