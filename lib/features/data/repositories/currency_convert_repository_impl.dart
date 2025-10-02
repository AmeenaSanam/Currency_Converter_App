import 'package:currency_rate_calculator/features/data/data_sources/currency_convert_remote_data_source.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/conversion_request_model.dart';
import 'package:currency_rate_calculator/features/domain/entities/conversion_result_entity.dart';
import 'package:currency_rate_calculator/features/domain/repositories/currency_convert_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CurrencyConvertRepository)
class CurrencyConvertRepositoryImpl implements CurrencyConvertRepository {
  final CurrencyConvertRemoteDataSource convertRemoteDataSource;

  CurrencyConvertRepositoryImpl({required this.convertRemoteDataSource});

  @override
  Future<ConversionResultEntity> convertCurrency(
    ConversionRequestModel conversionRequestModel,
  ) async {
    final response = await convertRemoteDataSource.convertCurrency(
      conversionRequestModel,
    );
    final toCurrency = conversionRequestModel.to;
    final convertedAmount = response.result[toCurrency] ?? 0;
    final rate = response.result['rate'] ?? 0;
    return ConversionResultEntity(
      base: response.base,
      amount: response.amount,
      convertedAmount: convertedAmount.toDouble(),
      rate: rate.toDouble(),
      toCurrency: toCurrency,
    );
  }
}
