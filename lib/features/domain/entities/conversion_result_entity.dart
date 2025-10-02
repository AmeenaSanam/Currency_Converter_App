class ConversionResultEntity {
  final String base;
  final double amount;
  final double convertedAmount;
  final double rate;
  final String toCurrency;

  ConversionResultEntity({
    required this.base,
    required this.amount,
    required this.convertedAmount,
    required this.rate,
    required this.toCurrency,
  });
}
