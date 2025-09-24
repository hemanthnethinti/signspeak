import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  String _userName = "Guest";
  String _email = "guest@example.com";
  String _city = "Unknown";
  int _translations = 0;
  String _preferredSignLanguage = "ASL";
  bool _voiceEnabled = true;
  bool _isLoading = false;
  String? _error;

  String get userName => _userName;
  String get email => _email;
  String get city => _city;
  int get translations => _translations;
  String get preferredSignLanguage => _preferredSignLanguage;
  bool get voiceEnabled => _voiceEnabled;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchUserData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      // Simulate fetching user data (replace with real API/storage call)
      await Future.delayed(Duration(seconds: 1));
      _userName = "Hemanth Kumar";
      _email = "hemanth@example.com";
      _city = "San Francisco";
      _translations = 203;
      _preferredSignLanguage = "ASL";
      _voiceEnabled = true;
    } catch (e) {
      _error = "Failed to fetch user data";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSignLanguage(String language) {
    _preferredSignLanguage = language;
    notifyListeners();
  }

  void toggleVoice(bool value) {
    _voiceEnabled = value;
    notifyListeners();
  }
}