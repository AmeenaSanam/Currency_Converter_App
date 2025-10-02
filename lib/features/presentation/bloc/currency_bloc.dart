import 'package:currency_rate_calculator/features/domain/usecases/currency_convert_usecase.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/currency_event.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/currency_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  final CurrencyConvertUsecase convertUsecase;

  String fromCurrency = 'USD';
  String toCurrency = 'INR';

  CurrencyBloc({required this.convertUsecase})
    : super(CurrencyInitial()) {
    on<ConvertCurrencyEvent>(_onConvertCurrency);
    on<SwapCurrencyEvent>(_onSwapCurrency);
  }

  Future<void> _onConvertCurrency(
    ConvertCurrencyEvent event,
    Emitter<CurrencyState> emit,
  ) async {
    emit(CurrencyLoading());
    try {
      final result = await convertUsecase.call(event.conversionRequestModel);
      emit(CurrencyLoaded(result));
    } catch (e) {
      emit(CurrencyError(e.toString()));
    }
  }

   void _onSwapCurrency(SwapCurrencyEvent event, Emitter<CurrencyState> emit) {
    final temp = fromCurrency;
    fromCurrency = toCurrency;
    toCurrency = temp;
  }
}
