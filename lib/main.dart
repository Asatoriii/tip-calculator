import 'package:flutter/material.dart';

void main() {
  runApp(const TipApp());
}

double? parseBill(String input) {
  return double.tryParse(input.trim());
}

({double tip, double total}) computeTip(double bill, int percent) {
  final tip = bill * percent / 100;

  return (
    tip: tip,
    total: bill + tip,
  );
}

class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tip Calculator',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
      ),

      home: const TipPage(),
    );
  }
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  final TextEditingController _billController =
      TextEditingController();

  int _selectedPercent = 15;

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bill = parseBill(_billController.text);

    final isValid = bill != null && bill >= 0;

    final result = isValid
        ? computeTip(bill, _selectedPercent)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        centerTitle: true,
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 450,
            ),

            child: Card(
              elevation: 3,

              child: Padding(
                padding: const EdgeInsets.all(24),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.calculate_outlined,
                      size: 55,
                      color: Colors.teal,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Calculate Your Tip',
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Bill Amount',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: _billController,
                      keyboardType:
                          const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        prefixText: '₱ ',
                        hintText: 'Enter bill amount',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.payments_outlined),
                      ),

                      onChanged: (_) {
                        setState(() {});
                      },
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Select Tip Percentage',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    SegmentedButton<int>(
                      segments: const [
                        ButtonSegment<int>(
                          value: 10,
                          label: Text('10%'),
                        ),
                        ButtonSegment<int>(
                          value: 15,
                          label: Text('15%'),
                        ),
                        ButtonSegment<int>(
                          value: 20,
                          label: Text('20%'),
                        ),
                      ],

                      selected: {_selectedPercent},

                      onSelectionChanged: (selection) {
                        setState(() {
                          _selectedPercent = selection.first;
                        });
                      },
                    ),

                    const SizedBox(height: 28),

                    if (isValid) ...[
                      _buildResult(
                        'Tip',
                        result!.tip,
                      ),

                      const SizedBox(height: 16),

                      const Divider(),

                      const SizedBox(height: 16),

                      _buildResult(
                        'Total',
                        result.total,
                        isTotal: true,
                      ),
                    ] else ...[
                      const Text(
                        'Enter a valid amount',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResult(
    String label,
    double amount, {
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 20 : 17,
            fontWeight:
                isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        Text(
          '₱${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 22 : 18,
            fontWeight: FontWeight.bold,
            color: isTotal ? Colors.teal : null,
          ),
        ),
      ],
    );
  }
}
