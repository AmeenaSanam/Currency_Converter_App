import 'package:currency_rate_calculator/features/data/models/request_model/register_request_model.dart';
import 'package:currency_rate_calculator/features/domain/entities/user_entity.dart';
import 'package:currency_rate_calculator/features/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUsecase {
  final AuthRepository authRepository;

  RegisterUsecase({required this.authRepository});

  Future<UserEntity> call(RegisterRequestModel registerRequestModel) {
    return authRepository.signUp(registerRequestModel);                                             
  }
}
