import 'package:currency_rate_calculator/features/data/models/request_model/conversion_request_model.dart';

abstract class CurrencyEvent {}

class ConvertCurrencyEvent extends CurrencyEvent {
  final ConversionRequestModel conversionRequestModel;

  ConvertCurrencyEvent(this.conversionRequestModel);
}

class SwapCurrencyEvent extends CurrencyEvent  {}
