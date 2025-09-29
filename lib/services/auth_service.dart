import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

class AuthService extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _currentUser;
  Box? _userBox;

  bool get isLoggedIn => _isLoggedIn;
  String? get currentUser => _currentUser;

  Future<void> initializeHive() async {
    _userBox = await Hive.openBox('user_data');
    
    // Check if user is already logged in
    _isLoggedIn = _userBox?.get('isLoggedIn', defaultValue: false) ?? false;
    _currentUser = _userBox?.get('currentUser');
    
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    // Demo login - In real app, this would connect to your backend
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    // Simple validation for demo
    if (username.isNotEmpty && password.length >= 4) {
      _isLoggedIn = true;
      _currentUser = username;
      
      // Save to local storage
      await _userBox?.put('isLoggedIn', true);
      await _userBox?.put('currentUser', username);
      
      notifyListeners();
      return true;
    }
    
    return false;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _currentUser = null;
    
    // Clear local storage
    await _userBox?.put('isLoggedIn', false);
    await _userBox?.delete('currentUser');
    
    notifyListeners();
  }

  Future<bool> isFirstTime() async {
    final box = await Hive.openBox('app_data');
    return box.get('isFirstTime', defaultValue: true);
  }

  Future<void> setNotFirstTime() async {
    final box = await Hive.openBox('app_data');
    await box.put('isFirstTime', false);
  }
}