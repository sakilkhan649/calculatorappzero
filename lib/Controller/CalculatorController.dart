import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Views/Button_value.dart';

// GetX Controller
class CalculatorController extends GetxController {
  var number1 = "".obs;
  var operand = "".obs;
  var number2 = "".obs;

  String get displayText {
    final text = "${number1.value}${operand.value}${number2.value}";
    return text.isEmpty ? "0" : text;
  }

  void onBtnTap(String value) {
    if (value == Btn.del) {
      delete();
      return;
    }
    if (value == Btn.clr) {
      clearAll();
      return;
    }
    if (value == Btn.per) {
      convertToPercentage();
      return;
    }
    if (value == Btn.calculate) {
      calculate();
      return;
    }

    appendValue(value);
  }

  void calculate() {
    if (number1.value.isEmpty) return;
    if (operand.value.isEmpty) return;
    if (number2.value.isEmpty) return;

    final double num1 = double.parse(number1.value);
    final double num2 = double.parse(number2.value);

    var result = 0.0;

    switch (operand.value) {
      case Btn.add:
        result = num1 + num2;
        break;
      case Btn.subtract:
        result = num1 - num2;
        break;
      case Btn.multiply:
        result = num1 * num2;
        break;
      case Btn.divide:
        result = num1 / num2;
        break;
      default:
    }

    number1.value = "$result";

    if (number1.value.endsWith(".0")) {
      number1.value = number1.value.substring(0, number1.value.length - 2);
    }
    operand.value = "";
    number2.value = "";
  }

  void convertToPercentage() {
    if (number1.value.isNotEmpty && operand.value.isNotEmpty && number2.value.isNotEmpty) {
      calculate();
    }
    if (operand.value.isNotEmpty) {
      return;
    }

    final number = double.parse(number1.value);
    number1.value = "${number / 100}";
    operand.value = "";
    number2.value = "";
  }

  void clearAll() {
    number1.value = "";
    operand.value = "";
    number2.value = "";
  }

  void delete() {
    if (number2.value.isNotEmpty) {
      number2.value = number2.value.substring(0, number2.value.length - 1);
    } else if (operand.value.isNotEmpty) {
      operand.value = "";
    } else if (number1.value.isNotEmpty) {
      number1.value = number1.value.substring(0, number1.value.length - 1);
    }
  }

  void appendValue(String value) {
    if (value != Btn.dot && int.tryParse(value) == null) {
      if (operand.value.isNotEmpty && number2.value.isNotEmpty) {
        calculate();
      }
      operand.value = value;
    } else if (number1.value.isEmpty || operand.value.isEmpty) {
      if (value == Btn.dot && number1.value.contains(Btn.dot)) return;
      if (value == Btn.dot && (number1.value.isEmpty || number1.value == Btn.dot)) {
        value = "0.";
      }
      number1.value += value;
    } else if (number2.value.isEmpty || operand.value.isNotEmpty) {
      if (value == Btn.dot && number2.value.contains(Btn.dot)) return;
      if (value == Btn.dot && (number2.value.isEmpty || number2.value == Btn.dot)) {
        value = "0.";
      }
      number2.value += value;
    }
  }

  Color getBtnColor(String value) {
    return [Btn.del, Btn.clr].contains(value)
        ? Colors.blueGrey
        : [
      Btn.per,
      Btn.multiply,
      Btn.add,
      Btn.subtract,
      Btn.divide,
      Btn.calculate,
    ].contains(value)
        ? Colors.orange
        : Colors.black87;
  }
}
