// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../core/services/api_service.dart' as _i608;
import '../core/services/firebase_service.dart' as _i359;
import '../features/data/data_sources/auth_remote_data_source.dart' as _i811;
import '../features/data/data_sources/currency_convert_remote_data_source.dart'
    as _i724;
import '../features/data/repositories/auth_repository_impl.dart' as _i790;
import '../features/data/repositories/currency_convert_repository_impl.dart'
    as _i679;
import '../features/domain/repositories/auth_repository.dart' as _i858;
import '../features/domain/repositories/currency_convert_repository.dart'
    as _i472;
import '../features/domain/usecases/currency_convert_usecase.dart' as _i462;
import '../features/domain/usecases/login_usecase.dart' as _i493;
import '../features/domain/usecases/register_usecase.dart' as _i207;
import '../features/presentation/bloc/auth_bloc.dart' as _i671;
import '../features/presentation/bloc/currency_bloc.dart' as _i142;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i608.ApiService>(() => _i608.ApiService());
    gh.lazySingleton<_i359.FirebaseService>(() => _i359.FirebaseService());
    gh.lazySingleton<_i724.CurrencyConvertRemoteDataSource>(
      () => _i724.CurrencyConvertRemoteDataSourceImpl(
        apiService: gh<_i608.ApiService>(),
      ),
    );
    gh.lazySingleton<_i811.AuthRemoteDataSource>(
      () => _i811.AuthRemoteDataSourceImpl(
        firebaseService: gh<_i359.FirebaseService>(),
      ),
    );
    gh.lazySingleton<_i858.AuthRepository>(
      () => _i790.AuthRepositoryImpl(
        authRemoteDataSource: gh<_i811.AuthRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i472.CurrencyConvertRepository>(
      () => _i679.CurrencyConvertRepositoryImpl(
        convertRemoteDataSource: gh<_i724.CurrencyConvertRemoteDataSource>(),
      ),
    );
    gh.factory<_i207.RegisterUsecase>(
      () => _i207.RegisterUsecase(authRepository: gh<_i858.AuthRepository>()),
    );
    gh.factory<_i462.CurrencyConvertUsecase>(
      () => _i462.CurrencyConvertUsecase(gh<_i472.CurrencyConvertRepository>()),
    );
    gh.factory<_i493.LoginUsecase>(
      () => _i493.LoginUsecase(gh<_i858.AuthRepository>()),
    );
    gh.factory<_i142.CurrencyBloc>(
      () => _i142.CurrencyBloc(
        convertUsecase: gh<_i462.CurrencyConvertUsecase>(),
      ),
    );
    gh.factory<_i671.AuthBloc>(
      () => _i671.AuthBloc(
        registerUsecase: gh<_i207.RegisterUsecase>(),
        loginUsecase: gh<_i493.LoginUsecase>(),
        authRepository: gh<_i858.AuthRepository>(),
      ),
    );
    return this;
  }
}
