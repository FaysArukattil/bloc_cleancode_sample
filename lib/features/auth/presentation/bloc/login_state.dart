import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

// Base state class
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

// Initial state
class LoginInitial extends LoginState {}

// Loading state
class LoginLoading extends LoginState {}

// Success state
class LoginSuccess extends LoginState {
  final User user;

  const LoginSuccess(this.user);

  @override
  List<Object> get props => [user];
}

// Failure state
class LoginFailure extends LoginState {
  final String message;

  const LoginFailure(this.message);

  @override
  List<Object> get props => [message];
}
