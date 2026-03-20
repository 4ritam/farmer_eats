import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:farmer_eats/core/storage/secure_storage_service.dart';

// States
abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {}

class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);
}

// Cubit
class LoginCubit extends Cubit<LoginState> {
  final SecureStorageService _secureStorage;
  static const String _authTokenKey = 'auth_token';

  LoginCubit({required SecureStorageService secureStorage})
    : _secureStorage = secureStorage,
      super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());

    final result = await _performLogin(email, password);

    result.fold((error) => emit(LoginFailure(error)), (token) async {
      await _secureStorage.write(_authTokenKey, token);
      emit(LoginSuccess());
    });
  }

  /// Simulated login — replace with actual API call via ApiClient
  Future<Either<String, String>> _performLogin(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      return left('Email and password are required');
    }

    // Simulate success — return a fake token
    return right('fake_auth_token_${DateTime.now().millisecondsSinceEpoch}');
  }
}
