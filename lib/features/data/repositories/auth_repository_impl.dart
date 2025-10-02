import 'package:currency_rate_calculator/features/data/data_sources/auth_remote_data_source.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/login_request_model.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/register_request_model.dart';
import 'package:currency_rate_calculator/features/domain/entities/user_entity.dart';
import 'package:currency_rate_calculator/features/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<UserEntity> signUp(RegisterRequestModel registerRequestModel) async {
    final userMap = await authRemoteDataSource.signUp(registerRequestModel);
    return UserEntity(uId: userMap['uid']!, email: userMap['email']!);
  }

  @override
  Future<UserEntity> signIn(LoginRequestModel loginRequestModel) async {
    final userMap = await authRemoteDataSource.signIn(loginRequestModel);
    return UserEntity(uId: userMap['uid']!, email: userMap['email']!);
  }

  @override
  Future<void> signOut() async {
    authRemoteDataSource.signOut();
  }

  @override
  UserEntity? getCurrentUser() {
    final userMap = authRemoteDataSource.getCurrentUser();
    if (userMap != null) {
      return UserEntity(uId: userMap['uid']!, email: userMap['email']!);
    } else {
      return null;
    }
  }
}
