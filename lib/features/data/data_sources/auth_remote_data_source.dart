import 'package:currency_rate_calculator/core/services/firebase_service.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/login_request_model.dart';
import 'package:currency_rate_calculator/features/data/models/request_model/register_request_model.dart';
import 'package:injectable/injectable.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, String>> signUp(RegisterRequestModel registerRequestModel);
  Future<Map<String, String>> signIn(LoginRequestModel loginRequestModel);
  Future<void> signOut();
  Map<String, String>? getCurrentUser();
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseService firebaseService;

  AuthRemoteDataSourceImpl({required this.firebaseService});

  @override
  Future<Map<String, String>> signUp(
    RegisterRequestModel registerRequestModel,
  ) async {
    final user = await firebaseService.signUp(
      registerRequestModel.email,
      registerRequestModel.password,
    );
    if (user != null) {
      return {'uid': user.uid, 'email': user.email ?? ''};
    } else {
      throw Exception('Registration failed');
    }
  }

  @override
  Future<Map<String, String>> signIn(
    LoginRequestModel loginRequestModel,
  ) async {
    final user = await firebaseService.signIn(
      loginRequestModel.email,
      loginRequestModel.password,
    );
    if (user != null) {
      return {'uid': user.uid, 'email': user.email ?? ''};
    } else {
      throw Exception('Login failed');
    }
  }

  @override
  Future<void> signOut() async {
    firebaseService.signOut();
  }

  @override
  Map<String, String>? getCurrentUser() {
    final user = firebaseService.currentUser;
    if (user != null) {
      return {'uid': user.uid, 'email': user.email ?? ''};
    } else {
      return null;
    }
  }
}
