import 'package:currency_rate_calculator/core/config/env.dart';
import 'package:currency_rate_calculator/core/services/api_service.dart';
import 'package:injectable/injectable.dart';

import '../models/request_model/conversion_request_model.dart';
import '../models/response_model/conversion_response_model.dart';

abstract class CurrencyConvertRemoteDataSource {
  Future<ConversionResponseModel> convertCurrency(
    ConversionRequestModel conversionRequestModel,
  );
}

@LazySingleton(as: CurrencyConvertRemoteDataSource)
class CurrencyConvertRemoteDataSourceImpl implements CurrencyConvertRemoteDataSource {
  final ApiService apiService;

  CurrencyConvertRemoteDataSourceImpl({required this.apiService});

  @override
  Future<ConversionResponseModel> convertCurrency(
    ConversionRequestModel conversionRequestModel,
  ) async {
    final response = await apiService.get(
      '/convert',
      queryParameters: conversionRequestModel.toJson(Env.accessKey),
    );
    if (response.statusCode == 200) {
      return ConversionResponseModel.fromJson(response.data);
    } else {
      throw Exception('Failed convert currency');
    }
  }
}
