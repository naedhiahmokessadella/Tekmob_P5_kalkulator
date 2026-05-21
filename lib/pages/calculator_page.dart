import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '';      // Angka / ekspresi yang tampil di layar
  String _result = '';       // Hasil perhitungan
  String _currentInput = ''; // Input angka saat ini
  String _operator = '';     // Operator yang dipilih (+, -, *, /)
  double? _firstNumber;      // Angka pertama yang disimpan
  bool _justCalculated = false; // Apakah baru saja menekan "="

  // Logika tombol

  void _onNumber(String num) {
    setState(() {
      if (_justCalculated) {
        // Mulai input baru setelah "="
        _currentInput = num;
        _display = num;
        _result = '';
        _justCalculated = false;
      } else {
        _currentInput += num;
        _display += num;
      }
    });
  }

  void _onDecimal() {
    if (_currentInput.contains('.')) return; // Sudah ada titik
    setState(() {
      if (_currentInput.isEmpty) {
        _currentInput = '0.';
        _display += '0.';
      } else {
        _currentInput += '.';
        _display += '.';
      }
    });
  }

  void _onOperator(String op) {
    if (_currentInput.isEmpty && _firstNumber == null) return;

    setState(() {
      if (_firstNumber != null && _currentInput.isNotEmpty) {
        // Hitung dulu jika sudah ada angka pertama
        _calculate();
        _operator = op;
        _display = '${_result} $op ';
        _firstNumber = double.tryParse(_result);
        _currentInput = '';
        _result = '';
      } else {
        _firstNumber = double.tryParse(_currentInput);
        _operator = op;
        _display += ' $op ';
        _currentInput = '';
      }
      _justCalculated = false;
    });
  }

  void _onEqual() {
    if (_firstNumber == null || _currentInput.isEmpty) return;

    setState(() {
      _calculate();
      _justCalculated = true;
    });
  }

  void _calculate() {
    final double second = double.tryParse(_currentInput) ?? 0;
    double res = 0;
    String errorMsg = '';

    switch (_operator) {
      case '+':
        res = _firstNumber! + second;
        break;
      case '-':
        res = _firstNumber! - second;
        break;
      case '*':
        res = _firstNumber! * second;
        break;
      case '/':
        if (second == 0) {
          errorMsg = 'Tidak bisa bagi dengan 0';
        } else {
          res = _firstNumber! / second;
        }
        break;
    }

    if (errorMsg.isNotEmpty) {
      _result = 'Error';
      _display = errorMsg;
      _firstNumber = null;
      _currentInput = '';
      _operator = '';
    } else {
      // Tampilkan tanpa desimal jika bulat
      _result = (res % 1 == 0) ? res.toInt().toString() : res.toString();
      _firstNumber = null;
      _currentInput = _result;
      _operator = '';
    }
  }

  void _onClear() {
    setState(() {
      _display = '';
      _result = '';
      _currentInput = '';
      _operator = '';
      _firstNumber = null;
      _justCalculated = false;
    });
  }

  // Widget tombol

  Widget _buildButton(String label, {Color? bgColor, Color? textColor}) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (label == 'C') {
            _onClear();
          } else if (label == '=') {
            _onEqual();
          } else if (['+', '-', '*', '/'].contains(label)) {
            _onOperator(label);
          } else if (label == '.') {
            _onDecimal();
          } else {
            _onNumber(label);
          }
        },
        child: Container(
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: bgColor ?? const Color(0xFFEEEEEE),
            border: Border.all(color: Colors.grey.shade300, width: 0.5),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w400,
                color: textColor ?? const Color(0xFF212121),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Build

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'kalkulator',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: const Color(0xFF00897B),
        elevation: 2,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── Display layar ──
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Ekspresi
                  Text(
                    _display,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.right,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Hasil
                  if (_result.isNotEmpty && _justCalculated)
                    Text(
                      _result,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFF212121),
                      ),
                      textAlign: TextAlign.right,
                    ),
                ],
              ),
            ),
          ),

          const Divider(height: 1, thickness: 1, color: Color(0xFFDDDDDD)),

          // Tombol angka & operator
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Baris 1: 7 8 9 /
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildButton('7'),
                      _buildButton('8'),
                      _buildButton('9'),
                      _buildButton('/'),
                    ],
                  ),
                ),
                // Baris 2: 4 5 6 *
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildButton('4'),
                      _buildButton('5'),
                      _buildButton('6'),
                      _buildButton('*'),
                    ],
                  ),
                ),
                // Baris 3: 1 2 3 -
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildButton('1'),
                      _buildButton('2'),
                      _buildButton('3'),
                      _buildButton('-'),
                    ],
                  ),
                ),
                // Baris 4: . 0 C +
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildButton('.'),
                      _buildButton('0'),
                      _buildButton(
                        'C',
                        textColor: const Color(0xFF00897B),
                      ),
                      _buildButton('+'),
                    ],
                  ),
                ),
                // Baris 5: =  (full width)
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildButton(
                        '=',
                        bgColor: Colors.white,
                        textColor: const Color(0xFF212121),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}