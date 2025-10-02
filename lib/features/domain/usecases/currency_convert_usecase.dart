import 'package:currency_rate_calculator/features/domain/entities/conversion_result_entity.dart';
import 'package:currency_rate_calculator/features/domain/repositories/currency_convert_repository.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/request_model/conversion_request_model.dart';

@injectable
class CurrencyConvertUsecase {
  final CurrencyConvertRepository convertRepository;

  CurrencyConvertUsecase(this.convertRepository);

  Future<ConversionResultEntity> call(
    ConversionRequestModel conversionRequestModel,
  ) async {
    return convertRepository.convertCurrency(conversionRequestModel);
  }
}
