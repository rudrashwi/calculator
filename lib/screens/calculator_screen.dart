import 'package:flutter/material.dart';

import '../utils/calculator_logic.dart';
import '../widgets/calc_button.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _output = '0';
  bool _isResult = false;
  bool _isScientific = false;

  void _onPress(String value) {
    setState(() {
      if (value == 'AC') {
        _expression = '';
        _output = '0';
        _isResult = false;
      } else if (value == 'DEL') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
          _output = _expression.isEmpty ? '0' : _expression;
          _isResult = false;
        }
      } else if (value == '=') {
        if (_expression.isNotEmpty) {
          _output = CalculatorLogic.calculate(_expression);
          _isResult = true;
        }
      } else if (_isScientific &&
          [
            'sin',
            'cos',
            'tan',
            'asin',
            'acos',
            'atan',
            'ln',
            'log',
            '√',
            '∛',
            'x²',
            'x³',
            '1/x',
            'x!'
          ].contains(value)) {
        if (_output != '0' && _output != 'Error') {
          _output = CalculatorLogic.handleFunction(_output, value);
          _expression = '$value($_output)';
          _isResult = true;
        }
      } else {
        if (_isResult &&
            !['+', '-', '×', '÷', '^', '%', '(', ')'].contains(value)) {
          _expression = '';
          _isResult = false;
        }
        _expression += value;
        _output = _expression;
        _isResult = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final isTablet = width > 600;
            final isDesktop = width > 900;
            final columns = isDesktop
                ? 6
                : isTablet
                    ? 5
                    : 4;

            return Column(
              children: [
                // ────── DISPLAY – FULL WIDTH ──────
                Expanded(
                  flex: 2,
                  child: Container(
                    width: double.infinity,
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.black54
                          : Colors.white,
                      borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(28)),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 4)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 40,
                          child: SingleChildScrollView(
                            reverse: true,
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            child: Text(
                              _expression.isEmpty ? '0' : _expression,
                              style: TextStyle(
                                  fontSize: 22, color: Colors.grey[600]),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Text(
                            _output,
                            style: const TextStyle(
                                fontSize: 48, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ────── TOGGLE ──────
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isScientific ? 'Scientific Mode' : 'Standard Mode',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Switch(
                        value: _isScientific,
                        activeColor: Colors.blue,
                        onChanged: (v) => setState(() => _isScientific = v),
                      ),
                    ],
                  ),
                ),

                // ────── BUTTON GRID (4 COLUMNS) ──────
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.count(
                      crossAxisCount: 4,
                      childAspectRatio: 1.1,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      physics: const BouncingScrollPhysics(),
                      children: _buildGridButtons(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildGridButtons() {
    final List<Widget> buttons = [];

    // Row 1
    buttons.addAll([
      _btn('AC', Colors.red[500], Colors.white),
      _btn('DEL', Colors.orange[500], Colors.white),
      _btn('%', Colors.orange[500], Colors.white),
      _btn('÷', Colors.blue[600], Colors.white),
    ]);

    // Row 2
    buttons.addAll([
      _btn('7'),
      _btn('8'),
      _btn('9'),
      _btn('×', Colors.blue[600], Colors.white),
    ]);

    // Row 3
    buttons.addAll([
      _btn('4'),
      _btn('5'),
      _btn('6'),
      _btn('-', Colors.blue[600], Colors.white),
    ]);

    // Row 4
    buttons.addAll([
      _btn('1'),
      _btn('2'),
      _btn('3'),
      _btn('+', Colors.blue[600], Colors.white),
    ]);

    // Row 5: 0 (wide), . (center), = (wide)
    buttons.addAll([
      _wideBtn('0'), // spans 2
      _btn('.'), // normal
      _wideBtn('=', Colors.green[600], Colors.white), // spans 2
    ]);

    // Scientific Buttons (only if enabled)
    if (_isScientific) {
      buttons.addAll([
        _btn('sin'),
        _btn('cos'),
        _btn('tan'),
        _btn('ln'),
        _btn('log'),
        _btn('√'),
        _btn('∛'),
        _btn('x²'),
        _btn('x³'),
        _btn('1/x'),
        _btn('x!'),
        _btn('('),
        _btn(')'),
        _btn('^'),
        _btn('π'),
        _btn('e'),
      ]);
    }

    return buttons;
  }

  Widget _btn(String text, [Color? bg, Color? fg]) {
    return CalcButton(
      text: text,
      bgColor: bg,
      textColor: fg,
      onTap: () => _onPress(text),
    );
  }

  Widget _wideBtn(String text, [Color? bg, Color? fg]) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: (constraints.maxWidth * 2) + 12, // 2 cells + spacing
          child: CalcButton(
            text: text,
            bgColor: bg,
            textColor: fg,
            isWide: true,
            onTap: () => _onPress(text),
          ),
        );
      },
    );
  }
}
