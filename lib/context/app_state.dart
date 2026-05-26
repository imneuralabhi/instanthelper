import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppMode { customer, worker }

class UserProfile {
  final String name;
  final String phone;
  final String location;
  final int walletBalance;

  const UserProfile({
    required this.name,
    required this.phone,
    required this.location,
    required this.walletBalance,
  });

  UserProfile copyWith({String? name, String? phone, String? location, int? walletBalance}) {
    return UserProfile(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      walletBalance: walletBalance ?? this.walletBalance,
    );
  }
}

class AppState extends ChangeNotifier {
  AppMode _mode = AppMode.customer;
  bool _isLoggedIn = false;
  bool _isWorkerAvailable = true;
  UserProfile _user = const UserProfile(
    name: 'Rahul Kumar',
    phone: '+91 98765 43210',
    location: 'Connaught Place, Delhi',
    walletBalance: 1240,
  );

  AppMode get mode => _mode;
  bool get isLoggedIn => _isLoggedIn;
  bool get isWorkerAvailable => _isWorkerAvailable;
  UserProfile get user => _user;

  AppState() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final modeStr = prefs.getString('mode');
    if (modeStr == 'worker') _mode = AppMode.worker;
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    notifyListeners();
  }

  Future<void> setMode(AppMode mode) async {
    _mode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('mode', mode == AppMode.customer ? 'customer' : 'worker');
    notifyListeners();
  }

  Future<void> setLoggedIn(bool v) async {
    _isLoggedIn = v;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', v);
    notifyListeners();
  }

  void setWorkerAvailable(bool v) {
    _isWorkerAvailable = v;
    notifyListeners();
  }

  void updateUser(UserProfile updated) {
    _user = updated;
    notifyListeners();
  }
}
