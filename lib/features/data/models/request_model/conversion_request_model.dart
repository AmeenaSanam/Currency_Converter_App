class ConversionRequestModel {
  final String from;
  final String to;
  final double amount;

  ConversionRequestModel({
    required this.from,
    required this.to,
    required this.amount,
  });

  Map<String, dynamic> toJson(String accessKey) => {
    'from': from,
    'to': to,
    'amount': amount.toString(),
    'access_key': accessKey,
  };
}
