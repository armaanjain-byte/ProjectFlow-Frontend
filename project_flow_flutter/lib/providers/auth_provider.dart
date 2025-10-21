import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_services.dart';
import '../services/secure_service_storage.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  String? _token;
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  String? get token => _token;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await SecureStorageService.getToken();
      final userData = await SecureStorageService.getUserData();

      if (token != null &&
          userData['id'] != null &&
          userData['name'] != null &&
          userData['email'] != null) {
        _token = token;
        _user = UserModel(
          id: userData['id']!,
          name: userData['name']!,
          email: userData['email']!,
        );
        _isAuthenticated = true;
      } else {
        _isAuthenticated = false;
      }
    } catch (e) {
      _isAuthenticated = false;
      _errorMessage = 'Error checking auth status';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await ApiService.register(
        name: name,
        email: email,
        password: password,
      );

      if (result['success'] == true) {
        _user = result['user'] as UserModel;
        _token = result['token'] as String;
        _isAuthenticated = true;

        await SecureStorageService.saveToken(_token!);
        await SecureStorageService.saveUserData(
          id: _user!.id,
          name: _user!.name,
          email: _user!.email,
        );

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'] as String?;
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Registration failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await ApiService.login(
        email: email,
        password: password,
      );

      if (result['success'] == true) {
        _user = result['user'] as UserModel;
        _token = result['token'] as String;
        _isAuthenticated = true;

        await SecureStorageService.saveToken(_token!);
        await SecureStorageService.saveUserData(
          id: _user!.id,
          name: _user!.name,
          email: _user!.email,
        );

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'] as String?;
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Login failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await SecureStorageService.clearAll();
    _user = null;
    _token = null;
    _isAuthenticated = false;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
