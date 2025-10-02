import 'package:currency_rate_calculator/features/data/models/request_model/conversion_request_model.dart';
import 'package:currency_rate_calculator/features/domain/entities/conversion_result_entity.dart';

abstract class CurrencyConvertRepository {
  Future<ConversionResultEntity> convertCurrency(
    ConversionRequestModel conversionRequestModel,
  );
}
