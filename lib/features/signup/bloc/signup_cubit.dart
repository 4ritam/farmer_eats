import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:farmer_eats/core/storage/secure_storage_service.dart';

// States
abstract class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {}

class SignupFailure extends SignupState {
  final String message;
  SignupFailure(this.message);
}

// Cubit
class SignupCubit extends Cubit<SignupState> {
  final SecureStorageService _secureStorage;
  static const String _authTokenKey = 'auth_token';

  SignupCubit({required SecureStorageService secureStorage})
    : _secureStorage = secureStorage,
      super(SignupInitial());

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(SignupLoading());

    final result = await _performSignup(name, email, password);

    result.fold((error) => emit(SignupFailure(error)), (token) async {
      await _secureStorage.write(_authTokenKey, token);
      emit(SignupSuccess());
    });
  }

  /// Simulated signup — replace with actual API call via ApiClient
  Future<Either<String, String>> _performSignup(
    String name,
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1));

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      return left('All fields are required');
    }

    // Simulate success — return a fake token
    return right('fake_auth_token_${DateTime.now().millisecondsSinceEpoch}');
  }
}
