import 'package:flutter/material.dart';
import 'package:yuno/data/repositories/auth_repository.dart';

class HomeViewModel  extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await _repo.login(email, password);

    _isLoading = false;
    notifyListeners();
  }
}
