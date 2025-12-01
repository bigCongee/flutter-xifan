import 'dart:convert';
import 'package:flutter_xifan/models/user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// await ref.read(userNotifierProvider.notifier).login(User(name: name, token: 'fake'));
// ref.read(userNotifierProvider.notifier).load();

final userNotifierProvider =
    NotifierProvider<UserNotifier, User?>(UserNotifier.new);

class UserNotifier extends Notifier<User?> {
  @override
  User? build() => null; // 初始无用户

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('user');
    state = data == null ? null : User.fromJson(jsonDecode(data));
  }

  Future<void> login(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(user.toJson()));
    state = user;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    state = null;
  }
}
