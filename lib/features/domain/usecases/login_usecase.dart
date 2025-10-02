import 'package:currency_rate_calculator/features/data/models/request_model/login_request_model.dart';
import 'package:injectable/injectable.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginUsecase {
  final AuthRepository authRepository;

  LoginUsecase(this.authRepository);

  Future<UserEntity> call(LoginRequestModel loginRequestModel) {
    return authRepository.signIn(loginRequestModel);                                             
  }
}
