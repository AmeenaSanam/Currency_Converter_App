import 'dart:async';

import 'package:currency_rate_calculator/core/constants/app_colors.dart';
import 'package:currency_rate_calculator/core/utils/snackbar_util.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/conversion_request_model.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/auth_bloc.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/auth_event.dart';
import 'package:currency_rate_calculator/features/presentation/screens/login_screen.dart';
import 'package:currency_rate_calculator/features/presentation/widgets/text_widget.dart';
import 'package:currency_rate_calculator/features/presentation/widgets/textfield_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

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

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController amountController = TextEditingController();
  bool _invalidBounce = false;
  bool _showResultCard = false;
  double _convertedValue = 0.0;
  String _fromCurrency = 'USD';
  String _toCurrency = 'INR';
  double _swapRotation = 0.0;
  bool _isPressed = false;

  final String _fromHero = 'from-chip';
  final String _toHero = 'to-chip';

  @override
  void initState() {
    super.initState();
    final bloc = context.read<CurrencyBloc>();
    _fromCurrency = bloc.fromCurrency;
    _toCurrency = bloc.toCurrency;
  }

  void _onSwap() {
    final bloc = context.read<CurrencyBloc>();
    bloc.add(SwapCurrencyEvent());
    setState(() {
      _swapRotation += 1.0;
      final tmp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = tmp;
      _showResultCard = false;
    });
  }

  void _openCurrencyPicker({required bool isFrom}) async {
    final selected = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => _CurrencyPickerSheet(
        heroTag: isFrom ? _fromHero : _toHero,
        initialCode: isFrom ? _fromCurrency : _toCurrency,
      ),
    );

    if (selected != null) {
      final code = selected['code'];
      if (code == null) return;

      setState(() {
        if (isFrom) {
          _fromCurrency = code;
        } else {
          _toCurrency = code;
        }
        _showResultCard = false;
      });
    }
  }

  void _onConvertPressed() {
    final text = amountController.text.replaceAll(',', '');
    final value = double.tryParse(text);
    if (value == null || value <= 0) {
      setState(() => _invalidBounce = true);
      Timer(
        const Duration(milliseconds: 400),
        () => setState(() => _invalidBounce = false),
      );
      return;
    }

    setState(() {
      _isPressed = true;
      _showResultCard = false;
    });

    Future.delayed(const Duration(milliseconds: 180), () {
      final bloc = context.read<CurrencyBloc>();
      bloc.add(
        ConvertCurrencyEvent(
          ConversionRequestModel(
            from: _fromCurrency,
            to: _toCurrency,
            amount: value,
          ),
        ),
      );
    });
  }

  Widget _buildChip(String code, {required bool isFrom}) {
    final heroTag = isFrom ? _fromHero : _toHero;
    final flag = kCurrencyFlags[code] ?? '🏳️';
    return GestureDetector(
      onTap: () => _openCurrencyPicker(isFrom: isFrom),
      child: Hero(
        tag: heroTag,
        child: Chip(
          avatar: Text(flag),
          label: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(code, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(
                kCurrencies.firstWhere(
                  (e) => e['code'] == code,
                  orElse: () => {'name': ''},
                )['name']!,
                style: const TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.primaryColor,
          title: CustomAppBarHeading(text: "Currency Converter"),
          actions: [
            IconButton(
              onPressed: () {
                context.read<AuthBloc>().add(SignOutEvent());
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              icon: Icon(Icons.logout_rounded, color: AppColors.white),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<CurrencyBloc, CurrencyState>(
          listener: (context, state) {
            if (state is CurrencyLoaded) {
              setState(() {
                _convertedValue = state.conversionResultEntity.convertedAmount;
                _showResultCard = true;
                _isPressed = false;
              });
            } else if (state is CurrencyError) {
              setState(() {
                _showResultCard = false;
                _isPressed = false;
              });
              SnackbarUtil.showSnackbbar(context, state.message);
            } else if (state is CurrencyLoading) {
              setState(() {
                _isPressed = true;
                _showResultCard = false;
              });
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(child: _buildChip(_fromCurrency, isFrom: true)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: AnimatedRotation(
                          turns: _swapRotation,
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          child: IconButton(
                            icon: const Icon(Icons.swap_horiz),
                            onPressed: _onSwap,
                          ),
                        ),
                      ),
                      Expanded(child: _buildChip(_toCurrency, isFrom: false)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AnimatedScale(
                    scale: _invalidBounce ? 0.98 : 1.0,
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.elasticInOut,
                    child: CustomTextFormFieldCurrency(
                      controller: amountController,
                      hintText: '0.00',
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      labelText: 'Amount ($_fromCurrency)',
                      prefixIcon: Text(
                        kCurrencyFlags[_fromCurrency] ?? '🏳️',
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTapDown: (_) => setState(() => _isPressed = true),
                    onTapUp: (_) => _onConvertPressed(),
                    onTapCancel: () => setState(() => _isPressed = false),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      transform: Matrix4.identity()
                        ..scale(_isPressed ? 0.98 : 1.0),
                      curve: Curves.easeOut,
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withValues(alpha: 0.12),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (state is CurrencyLoading)
                            const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.white,
                              ),
                            ),
                          const SizedBox(width: 8),
                          const Text(
                            'Convert',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 450),
                    child: _showResultCard
                        ? _ResultCard(
                            key: const ValueKey('resultCard'),
                            from: _fromCurrency,
                            to: _toCurrency,
                            amount:
                                double.tryParse(
                                  amountController.text.replaceAll(',', ''),
                                ) ??
                                0,
                            converted: _convertedValue,
                          )
                        : const SizedBox(
                            key: ValueKey('emptyCard'),
                            height: 120,
                            child: Center(
                              child: Text(
                                'No conversion yet',
                                style: TextStyle(color: AppColors.textBlack),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CurrencyPickerSheet extends StatefulWidget {
  final String heroTag;
  final String initialCode;
  const _CurrencyPickerSheet({
    required this.heroTag,
    required this.initialCode,
  });

  @override
  State<_CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<_CurrencyPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _list = kCurrencies;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    if (!mounted) return;
    final q = _searchController.text.toLowerCase();
    setState(() {
      _list = kCurrencies.where((c) {
        final code = c['code'] ?? '';
        final name = c['name'] ?? '';
        return code.toLowerCase().contains(q) || name.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (_, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            children: [
              Hero(
                tag: widget.heroTag,
                child: Material(
                  color: AppColors.transparent,
                  child: ListTile(
                    leading: Text(
                      kCurrencyFlags[widget.initialCode] ?? '🏳️',
                      style: const TextStyle(fontSize: 28),
                    ),
                    title: Text(
                      widget.initialCode,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search currency code or name',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: AppColors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: AppColors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: AppColors.primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  itemCount: _list.length,
                  itemBuilder: (_, i) {
                    final item = _list[i];
                    final code = item['code'];
                    final name = item['name'];

                    if (code == null || name == null) return const SizedBox();

                    return ListTile(
                      leading: Text(
                        kCurrencyFlags[code] ?? '🏳️',
                        style: const TextStyle(fontSize: 22),
                      ),
                      title: Text('$code — $name'),
                      onTap: () {
                        Navigator.of(context).pop({'code': code, 'name': name});
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearch);
    _searchController.dispose();
    super.dispose();
  }
}

class _ResultCard extends StatelessWidget {
  final String from;
  final String to;
  final double amount;
  final double converted;

  const _ResultCard({
    super.key,
    required this.from,
    required this.to,
    required this.amount,
    required this.converted,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(symbol: '', decimalDigits: 2);
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${formatter.format(amount)} $from → ${formatter.format(converted)} $to',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
