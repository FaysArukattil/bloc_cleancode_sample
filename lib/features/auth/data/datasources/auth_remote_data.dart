import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/constants.dart';
import '../models/user_model.dart';

// Remote data source interface
abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
}

// Remote data source implementation
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;
  final Logger logger;

  AuthRemoteDataSourceImpl({required this.client, required this.logger});

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(
      "${ApiConstants.baseUrl}${ApiConstants.loginEndpoint}",
    );

    final headers = {
      'accept': 'application/json',
      "Content-Type": "application/json",
    };

    final body = jsonEncode({"email": email, "password": password});

    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        logger.i("Login successful: ${response.body}");
        final json = jsonDecode(response.body);
        return UserModel.fromJson(json);
      } else {
        throw ServerException("Invalid email or password");
      }
    } catch (e) {
      logger.e("Login error: $e");
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }
}
