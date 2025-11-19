import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

// Login use case - contains business logic
class LoginUser implements UseCase<User, LoginParams> {
  final AuthRepository repository;

  LoginUser(this.repository);

  @override
  Future<Result<User>> call(LoginParams params) async {
    // Validate email
    final emailError = Validators.validateEmail(params.email);
    if (emailError != null) {
      return Result<User>.error(ValidationFailure(emailError));
    }

    // Validate password
    final passwordError = Validators.validatePassword(params.password);
    if (passwordError != null) {
      return Result<User>.error(ValidationFailure(passwordError));
    }

    // If validation passes, call repository
    return await repository.login(
      email: params.email,
      password: params.password,
    );
  }
}

// Parameters for login use case
class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
