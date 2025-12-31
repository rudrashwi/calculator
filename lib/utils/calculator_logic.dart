import 'dart:math';

import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  static String calculate(String expression) {
    try {
      String exp = expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('π', pi.toString())
          .replaceAll('e', e.toString())
          .replaceAll('rand', Random().nextDouble().toString());

      Parser p = Parser();
      Expression mathExp = p.parse(exp);
      ContextModel cm = ContextModel();
      double eval = mathExp.evaluate(EvaluationType.REAL, cm);
      return _format(eval);
    } catch (e) {
      return 'Error';
    }
  }

  static String handleFunction(String input, String func) {
    try {
      double value = double.parse(input);
      double result = 0.0;

      switch (func) {
        // Trig
        case 'sin':
          result = sin(degToRad(value));
          break;
        case 'cos':
          result = cos(degToRad(value));
          break;
        case 'tan':
          result = tan(degToRad(value));
          break;
        case 'asin':
          result = radToDeg(asin(value));
          break;
        case 'acos':
          result = radToDeg(acos(value));
          break;
        case 'atan':
          result = radToDeg(atan(value));
          break;

        // Hyperbolic
        //   case 'sinh': result = sinh(value); break;
        //   case 'cosh': result = cosh(value); break;
        //   case 'tanh': result = tanh(value); break;

        // Log
        case 'ln':
          result = log(value);
          break;
        case 'log':
          result = log(value) / log(10);
          break;

        // Roots & Powers
        case '√':
          result = sqrt(value);
          break;
        //case '∛': result = pow(value, 1 / 3); break;
        case 'x²':
          result = value * value;
          break;
        case 'x³':
          result = value * value * value;
          break;
        case '1/x':
          result = 1 / value;
          break;

        // Rounding
        case 'floor':
          result = value.floorToDouble();
          break;
        case 'ceil':
          result = value.ceilToDouble();
          break;
        case 'round':
          result = value.roundToDouble();
          break;

        // Other
        case 'abs':
          result = value.abs();
          break;
        case 'sign':
          result = value.sign;
          break;
        case 'x!':
          if (value >= 0 && value == value.truncate()) {
            result = _factorial(value.toInt());
          } else
            return 'Error';
          break;

        default:
          return 'Error';
      }
      return _format(result);
    } catch (e) {
      return 'Error';
    }
  }

  static double degToRad(double deg) => deg * pi / 180;
  static double radToDeg(double rad) => rad * 180 / pi;

  static double _factorial(int n) {
    if (n <= 1) return 1;
    return n * _factorial(n - 1);
  }

  static String _format(double value) {
    if (value.isNaN || value.isInfinite) return 'Error';
    if (value == value.truncate()) return value.toInt().toString();
    return value
        .toStringAsFixed(6)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }
}
