import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _angka1 = TextEditingController();
  final TextEditingController _angka2 = TextEditingController();
  String _hasil = '';

  void hitung(String operator) {
    final a = _angka1.text.trim();
    final b = _angka2.text.trim();

    if (a.isEmpty || b.isEmpty) {
      setState(() => _hasil = '⚠️ Input tidak boleh kosong!');
      return;
    }

    final num1 = double.tryParse(a);
    final num2 = double.tryParse(b);

    if (num1 == null || num2 == null) {
      setState(() => _hasil = '❌ Masukkan angka yang valid!');
      return;
    }

    double result;
    switch (operator) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '×':
        result = num1 * num2;
        break;
      case '÷':
        if (num2 == 0) {
          setState(() => _hasil = '🚫 Error: Tidak bisa membagi dengan nol!');
          return;
        }
        result = num1 / num2;
        break;
      default:
        return;
    }

    String hasilStr = result.toString();
    if (hasilStr.endsWith('.0')) hasilStr = hasilStr.substring(0, hasilStr.length - 2);
    setState(() => _hasil = '= $hasilStr');
  }

  @override
  void dispose() {
    _angka1.dispose();
    _angka2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Card(
            color: theme.cardColor,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    controller: _angka1,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Angka Pertama',
                      prefixIcon: Icon(Icons.looks_one, color: theme.primaryColor),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _angka2,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Angka Kedua',
                      prefixIcon: Icon(Icons.looks_two, color: theme.primaryColor),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _btn('+', Colors.orange, theme),
              _btn('-', Colors.orange, theme),
              _btn('×', Colors.orange, theme),
              _btn('÷', Colors.orange, theme),
            ],
          ),
          const SizedBox(height: 30),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: theme.dividerColor),
            ),
            child: Column(
              children: [
                Text(
                  'HASIL',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: theme.textTheme.bodyLarge?.color),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _hasil.isEmpty ? 'Belum dihitung' : _hasil,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: _hasil.startsWith('=') ? theme.primaryColor : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () {
              _angka1.clear();
              _angka2.clear();
              setState(() => _hasil = '');
            },
            icon: const Icon(Icons.clear_all),
            label: const Text('Reset Semua'),
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _btn(String op, Color color, ThemeData theme) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: ElevatedButton(
          onPressed: () => hitung(op),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: theme.brightness == Brightness.dark ? Colors.black : Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: Text(op, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}