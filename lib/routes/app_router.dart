import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/user_provider.dart';
import '../pages/main_tab_page.dart';
import '../pages/home/index.dart';
import '../pages/device/index.dart';
import '../pages/mall/index.dart';
import '../pages/my/index.dart';
import '../pages/login/index.dart';
import '../models/user.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);

  ref.listen<User?>(userNotifierProvider, (_, __) => refresh.value++);

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: refresh,
    // redirect: (context, state) {
    //   final user = ref.read(userNotifierProvider);
    //   final loggingIn = state.fullPath == '/login';
    //   if (user == null && !loggingIn) return '/login';
    //   if (user != null && loggingIn) return '/home';
    //   return null;
    // },
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            MainTabPage(child: child, location: state.fullPath ?? '/home'),
        routes: [
          GoRoute(path: '/home', builder: (c, s) => const HomeView()),
          GoRoute(path: '/device', builder: (c, s) => const DevicePage()),
          GoRoute(path: '/mall', builder: (c, s) => const MallPage()),
          GoRoute(path: '/me', builder: (c, s) => const MePage()),
        ],
      ),
      GoRoute(path: '/login', builder: (c, s) => const LoginPage()),
    ],
  );
});
