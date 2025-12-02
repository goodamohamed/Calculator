import 'number-formatter.dart';

class Calculations {
  static const PERIOD = '.';
  static const MULTIPLY = '*';
  static const SUBTRACT = '-';
  static const ADD = '+';
  static const DIVIDE = '/';
  static const CLEAR = 'CLEAR';
  static const EQUAL = '=';
  static const OPERATIONS = [
    Calculations.ADD,
    Calculations.MULTIPLY,
    Calculations.SUBTRACT,
    Calculations.DIVIDE,
  ];

  static double add(double a, double b) => a + b;
  static double subtract(double a, double b) => a - b;
  static double divide(double a, double b) => a / b;
  static double multiply(double a, double b) => a  * b;
}

class Calculator {
  static String parseString(String text) {
    String expr = text.replaceAll(' ', '');

    if (expr.isEmpty) return text;

    RegExp tokenReg = RegExp(r"\d+(?:\.\d+)?|[+\-*/]");
    List<String> rawTokens = tokenReg.allMatches(expr).map((m) => m.group(0)!).toList();

    if (rawTokens.isEmpty) return text;

    List<String> tokens = [];
    int i = 0;
    while (i < rawTokens.length) {
      String tk = rawTokens[i];
      if (tk == '-' && (i == 0 || ['+', '-', '*', '/'].contains(rawTokens[i - 1]))) {
        if (i + 1 < rawTokens.length && RegExp(r"^\d+(?:\.\d+)?$").hasMatch(rawTokens[i + 1])) {
          tokens.add('-' + rawTokens[i + 1]);
          i += 2;
          continue;
        }
      }
      tokens.add(tk);
      i += 1;
    }

    Map<String, int> prec = {'+': 1, '-': 1, '*': 2, '/': 2};
    List<String> output = [];
    List<String> ops = [];

    for (var tk in tokens) {
      if (RegExp(r"^[-]?\d+(?:\.\d+)?$").hasMatch(tk)) {
        output.add(tk);
      } else if (prec.containsKey(tk)) {
        while (ops.isNotEmpty && prec.containsKey(ops.last) &&
            ((prec[ops.last]! > prec[tk]!) || (prec[ops.last]! == prec[tk]!))) {
          output.add(ops.removeLast());
        }
        ops.add(tk);
      }
    }

    while (ops.isNotEmpty) {
      output.add(ops.removeLast());
    }

    // Evaluate RPN
    List<double> stack = [];
    for (var tk in output) {
      if (RegExp(r"^[-]?\d+(?:\.\d+)?$").hasMatch(tk)) {
        stack.add(double.parse(tk));
      } else {
        if (stack.length < 2) return text; 
        double b = stack.removeLast();
        double a = stack.removeLast();
        double res;
        switch (tk) {
          case '+':
            res = Calculations.add(a, b);
            break;
          case '-':
            res = Calculations.subtract(a, b);
            break;
          case '*':
            res = Calculations.multiply(a, b);
            break;
          case '/':
            res = Calculations.divide(a, b);
            break;
          default:
            return text;
        }
        stack.add(res);
      }
    }

    if (stack.length != 1) return text;

    return NumberFormatter.format(stack.first.toString());
  }

  static String addPeriod(String calculatorString) {
    if (calculatorString.isEmpty) {
      return calculatorString = '0${Calculations.PERIOD}';
    }

    int lastOpIndex = -1;
    for (var op in Calculations.OPERATIONS) {
      int idx = calculatorString.lastIndexOf(op);
      if (idx > lastOpIndex) lastOpIndex = idx;
    }

    String lastNumber = (lastOpIndex == -1)
        ? calculatorString
        : calculatorString.substring(lastOpIndex + 1);

    lastNumber = lastNumber.trim();
    if (lastNumber.contains(Calculations.PERIOD)) {
      return calculatorString;
    }

    return calculatorString += Calculations.PERIOD;
  }

  static bool includesOperation(String calculatorString) {
    for (var operation in Calculations.OPERATIONS) {
      if (calculatorString.contains(operation)) {
        return true;
      }
    }

    return false;
  }
}
