import 'package:currency_rate_calculator/features/data/models/request_model/login_request_model.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/register_request_model.dart';
import 'package:currency_rate_calculator/features/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signUp(RegisterRequestModel registerRequestModel);
  Future<UserEntity> signIn(LoginRequestModel loginRequestModel);
  Future<void> signOut();
  UserEntity? getCurrentUser();
}
