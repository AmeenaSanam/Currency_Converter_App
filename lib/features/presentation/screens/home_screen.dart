// home_screen.dart
import 'package:currency_rate_calculator/features/data/models/request_model/conversion_request_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/currency_bloc.dart';
import '../bloc/currency_event.dart';
import '../bloc/currency_state.dart';

const Map<String, String> kCurrencyFlags = {
  'USD': '🇺🇸',
  'EUR': '🇪🇺',
  'INR': '🇮🇳',
  'GBP': '🇬🇧',
  'AUD': '🇦🇺',
  'JPY': '🇯🇵',
};

final List<Map<String, String>> kCurrencies = [
  {'code': 'USD', 'name': 'United States Dollar'},
  {'code': 'EUR', 'name': 'Euro'},
  {'code': 'INR', 'name': 'Indian Rupee'},
  {'code': 'GBP', 'name': 'British Pound'},
  {'code': 'AUD', 'name': 'Australian Dollar'},
  {'code': 'JPY', 'name': 'Japanese Yen'},
];


class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CurrencyBloc>();

    return Scaffold(
      appBar: AppBar(title: const Text("Currency Converter")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              decoration: const InputDecoration(labelText: "Amount"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("From: ${bloc.fromCurrency}"),
                IconButton(
                  onPressed: () => bloc.add(SwapCurrencyEvent()),
                  icon: const Icon(Icons.swap_horiz),
                ),
                Text("To: ${bloc.toCurrency}"),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final amount = double.tryParse(amountController.text) ?? 0;
                bloc.add(
                  ConvertCurrencyEvent(
                    ConversionRequestModel(
                      from: bloc.fromCurrency,
                      to: bloc.toCurrency,
                      amount: amount,
                    ),
                  ),
                );
              },
              child: const Text("Convert"),
            ),
            const SizedBox(height: 20),
            BlocBuilder<CurrencyBloc, CurrencyState>(
              builder: (context, state) {
                if (state is CurrencyLoading) {
                  return const CircularProgressIndicator();
                } else if (state is CurrencyLoaded) {
                  return Text(
                    "${state.conversionResultEntity.amount} ${state.conversionResultEntity.base} = ${state.conversionResultEntity.convertedAmount.toStringAsFixed(2)} ${state.conversionResultEntity.toCurrency}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                } else if (state is CurrencyError) {
                  return Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
