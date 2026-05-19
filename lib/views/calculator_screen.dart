
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  static const List<String> _buttons = [
    'C',
    '<-',
    '%',
    '/',
    '7',
    '8',
    '9',
    '*',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '.',
    '0',
    '=',
  ];

  String _display = '0';

  double? _firstNumber;
  String? _operator;
  bool _shouldReset = false;

  bool _isOperator(String text) {
    return ['+', '-', '*', '/', '%'].contains(text);
  }

  double _getDisplayValue() {
    return double.tryParse(_display) ?? 0;
  }

  String _formatResult(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  void _clear() {
    setState(() {
      _display = '0';
      _firstNumber = null;
      _operator = null;
      _shouldReset = false;
    });
  }

  void _backspace() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
    });
  }

  void _onNumberPress(String value) {
    setState(() {
      if (_shouldReset) {
        _display = value == '.' ? '0.' : value;
        _shouldReset = false;
        return;
      }

      if (value == '.') {
        if (_display.contains('.')) return;
        _display += '.';
        return;
      }

      if (_display == '0') {
        _display = value;
      } else {
        _display += value;
      }
    });
  }

  void _onOperatorPress(String operator) {
    setState(() {
      _firstNumber = _getDisplayValue();
      _operator = operator;
      _shouldReset = true;
    });
  }

  void _calculate() {
    if (_firstNumber == null || _operator == null) return;

    final secondNumber = _getDisplayValue();

    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstNumber! + secondNumber;
        break;

      case '-':
        result = _firstNumber! - secondNumber;
        break;

      case '*':
        result = _firstNumber! * secondNumber;
        break;

      case '/':
        if (secondNumber == 0) {
          _display = 'Error';
          _firstNumber = null;
          _operator = null;
          _shouldReset = true;
          return;
        }
        result = _firstNumber! / secondNumber;
        break;

      case '%':
        result = _firstNumber! % secondNumber;
        break;
    }

    setState(() {
      _display = _formatResult(result);
      _firstNumber = null;
      _operator = null;
      _shouldReset = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(16),
                child: Text(
                  _display,
                  style: TextStyle(
  fontSize: 48,
  fontWeight: FontWeight.bold,
  color: _display == 'Error' ? Colors.red : Colors.black,
),
                ),
              ),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _buttons.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, index) {
                final buttonText = _buttons[index];

                final isOperator = _isOperator(buttonText);
                final isAction =
                    buttonText == 'C' ||
                    buttonText == '<-' ||
                    buttonText == '=';

                return ElevatedButton(
                  onPressed: () {
                    if (buttonText == 'C') {
                      _clear();
                    } else if (buttonText == '<-') {
                      _backspace();
                    } else if (buttonText == '=') {
                      _calculate();
                    } else if (_isOperator(buttonText)) {
                      _onOperatorPress(buttonText);
                    } else {
                      _onNumberPress(buttonText);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 2,
                    backgroundColor: isAction
                        ? Colors.blue.shade100
                        : isOperator
                            ? Colors.orange.shade100
                            : Colors.grey.shade200,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    buttonText,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: isAction
                          ? FontWeight.bold
                          : FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}