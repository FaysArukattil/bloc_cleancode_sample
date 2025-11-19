import '../../../../core/utils/result.dart';
import '../entities/user.dart';

// Repository interface - domain layer defines contract
abstract class AuthRepository {
  Future<Result<User>> login({required String email, required String password});
}
