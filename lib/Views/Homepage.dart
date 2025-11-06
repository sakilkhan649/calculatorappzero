import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controller/CalculatorController.dart';
import 'Button_value.dart';

class CalculatorHomepage extends StatelessWidget {
  const CalculatorHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CalculatorController());
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Output
            Expanded(
              child: SingleChildScrollView(
                reverse: true,
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(10),
                  child: Obx(
                    () => Text(
                      controller.displayText,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 68,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Buttons
            Wrap(
              children: Btn.buttonValues
                  .map(
                    (value) => SizedBox(
                      width: value == Btn.n0
                          ? screenSize.width / 2
                          : (screenSize.width / 4),
                      height: screenSize.height / 8,
                      child: _buildButton(value, controller),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String value, CalculatorController controller) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Material(
        color: controller.getBtnColor(value),
        shape: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white24),
          borderRadius: BorderRadius.circular(100),
        ),
        child: InkWell(
          onTap: () => controller.onBtnTap(value),
          child: Center(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// import 'Button_value.dart';
//
// class CalculatorHomepage extends StatefulWidget {
//   const CalculatorHomepage({super.key});
//
//   @override
//   State<CalculatorHomepage> createState() => _CalculatorHomepageState();
// }
//
// class _CalculatorHomepageState extends State<CalculatorHomepage> {
//   String number1 = ""; // .0-9
//   String operand = ""; //+ - * /
//   String number2 = ""; //. 0-9
//
//   @override
//   Widget build(BuildContext context) {
//     final screenSize = MediaQuery.of(context).size;
//
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             //output
//             Expanded(
//               child: SingleChildScrollView(
//                 reverse: true,
//                 child: Container(
//                   alignment: Alignment.bottomRight,
//                   padding: EdgeInsets.all(10),
//                   child: Text(
//                     "$number1$operand$number2".isEmpty
//                         ? "0"
//                         : "$number1$operand$number2",
//                     textAlign: TextAlign.end,
//                     style: TextStyle(fontSize: 68, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ),
//
//             //buttons
//             Wrap(
//               children: Btn.buttonValues
//                   .map(
//                     (value) => SizedBox(
//                       width: value == Btn.n0
//                           ? screenSize.width / 2
//                           : (screenSize.width / 4),
//                       height: screenSize.height / 8,
//                       child: buildButton(value),
//                     ),
//                   )
//                   .toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildButton(value) {
//     return Padding(
//       padding: const EdgeInsets.all(4.0),
//       child: Material(
//         color: getBtnColor(value),
//         shape: OutlineInputBorder(
//           borderSide: BorderSide(color: Colors.white24),
//           borderRadius: BorderRadius.circular(100),
//         ),
//         child: InkWell(
//           onTap: () => onBtnTap(value),
//           child: Center(
//             child: Text(
//               value,
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//   //###########
//
//   void onBtnTap(String value) {
//     if (value == Btn.del) {
//       delete();
//       return;
//     }
//     if (value == Btn.clr) {
//       clearAll();
//       return;
//     }
//     if (value == Btn.per) {
//       convertToPercentage();
//       return;
//     }
//     if (value == Btn.calculate) {
//       calculate();
//       return;
//     }
//
//     appendValue(value);
//   }
//
//   //##############
//
//   // calculates the result
//
//   void calculate() {
//     if (number1.isEmpty) return;
//     if (operand.isEmpty) return;
//     if (number2.isEmpty) return;
//
//     final double num1 = double.parse(number1);
//     final double num2 = double.parse(number2);
//
//     var result = 0.0;
//
//     switch (operand) {
//       case Btn.add:
//         result = num1 + num2;
//
//         break;
//       case Btn.subtract:
//         result = num1 - num2;
//
//         break;
//       case Btn.multiply:
//         result = num1 * num2;
//
//         break;
//       case Btn.divide:
//         result = num1 / num2;
//
//         break;
//       default:
//     }
//     setState(() {
//       number1 = "$result";
//
//       if (number1.endsWith(".0")) {
//         number1 = number1.substring(0, number1.length - 2);
//       }
//       operand = "";
//       number2 = "";
//     });
//   }
//
//   //############
//
//   //converts output to %
//
//   void convertToPercentage() {
//     // ex: 434+324
//     if (number1.isNotEmpty && operand.isNotEmpty && number2.isNotEmpty) {
//       //calculate before conversion
//       calculate();
//     }
//     if (operand.isNotEmpty) {
//       // cannot be converted
//       return;
//     }
//
//     final number = double.parse(number1);
//     setState(() {
//       number1 = "${number / 100}";
//       operand = "";
//       number2 = "";
//     });
//   }
//
//   //#############
//   //clears all output
//   void clearAll() {
//     setState(() {
//       number1 = "";
//       operand = "";
//       number2 = "";
//     });
//   }
//
//   //###############
//   // delete one from the end
//   void delete() {
//     if (number2.isNotEmpty) {
//       //12323 => 1232
//       number2 = number2.substring(0, number2.length - 1);
//     } else if (operand.isNotEmpty) {
//       operand = "";
//     } else if (number1.isNotEmpty) {
//       number1 = number1.substring(0, number1.length - 1);
//     }
//     setState(() {});
//   }
//
//   //#############
//   // appends value to the end
//   void appendValue(String value) {
//     // number1 operand number2
//     // 234      +        5324
//
//     // if is operend and cot "."
//     if (value != Btn.dot && int.tryParse(value) == null) {
//       // operend pressed
//       if (operand.isNotEmpty && number2.isNotEmpty) {
//         //todo calculate the equation before assingjng new opareand
//         calculate();
//       }
//       operand = value;
//     }
//     //assign value to number1 variable
//     else if (number1.isEmpty || operand.isEmpty) {
//       //check if value is "." | ex:number1 = "1.2"
//       if (value == Btn.dot && number1.contains(Btn.dot)) return;
//       if (value == Btn.dot && (number1.isEmpty || number1 == Btn.dot)) {
//         // number = "" | "0"
//
//         value = "0.";
//       }
//       number1 += value;
//     }
//     //assign value to number2 variable
//     else if (number2.isEmpty || operand.isNotEmpty) {
//       //check if value is "." | ex:number1 = "1.2"
//       if (value == Btn.dot && number2.contains(Btn.dot)) return;
//       if (value == Btn.dot && (number2.isEmpty || number2 == Btn.dot)) {
//         // ex: number = "" | "0"
//
//         value = "0.";
//       }
//       number2 += value;
//     }
//
//     setState(() {});
//   }
//
//   //#############
//
//   Color getBtnColor(value) {
//     return [Btn.del, Btn.clr].contains(value)
//         ? Colors.blueGrey
//         : [
//             Btn.per,
//             Btn.multiply,
//             Btn.add,
//             Btn.subtract,
//             Btn.divide,
//             Btn.calculate,
//           ].contains(value)
//         ? Colors.orange
//         : Colors.black87;
//   }
// }
