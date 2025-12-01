import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/user_provider.dart';

class MePage extends ConsumerStatefulWidget {
  const MePage({super.key});

  @override
  ConsumerState<MePage> createState() => _MePageState();
}

class _MePageState extends ConsumerState<MePage> {
  @override
  void initState() {
    super.initState();
    // 异步加载本地存储的用户
    Future.microtask(() => ref.read(userNotifierProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: Text('me'.tr())),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (user != null)
              Text('Hello, ${user.name}!', style: const TextStyle(fontSize: 20))
            else
              const Text('Not logged in', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (user != null) {
                  await ref.read(userNotifierProvider.notifier).logout();
                } else {
                  if (mounted) context.go('/login');
                }
              },
              child: Text(user == null ? 'Login' : 'Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
