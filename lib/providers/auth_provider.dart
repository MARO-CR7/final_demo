import 'package:final_demo/models/auth_model.dart';
import 'package:final_demo/services/auth_service.dart';
import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  Auth? auth;

  Future<bool> signupProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final tempList = await AuthService.signUp(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );

    auth = tempList;
    return tempList.status;
  }

  Future<bool> loginProvider({
    required String email,
    required String password,
  }) async {
    final tempList = await AuthService.login(
      email: email,
      password: password,
    );

    auth = tempList;
    return tempList.status;
  }
}
