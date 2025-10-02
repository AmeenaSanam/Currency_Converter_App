class ConversionResponseModel {
  final String base;
  final double amount;
  final Map<String, dynamic> result;

  ConversionResponseModel({
    required this.base,
    required this.amount,
    required this.result,
  });

  factory ConversionResponseModel.fromJson(Map<String, dynamic> json) {
    return ConversionResponseModel(
      base: json['base'],
      amount: double.tryParse(json['amount'].toString()) ?? 0,
      result: Map<String, dynamic>.from(json['result']),
    );
  }
}
