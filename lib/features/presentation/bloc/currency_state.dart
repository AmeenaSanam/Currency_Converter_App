import '../../domain/entities/conversion_result_entity.dart';

abstract class CurrencyState {}

class CurrencyInitial extends CurrencyState {}

class CurrencyLoading extends CurrencyState {}

class CurrencyLoaded extends CurrencyState {
  final ConversionResultEntity conversionResultEntity;

  CurrencyLoaded(this.conversionResultEntity);
}

class CurrencyError extends CurrencyState {
  final String message;
  CurrencyError(this.message);
}
