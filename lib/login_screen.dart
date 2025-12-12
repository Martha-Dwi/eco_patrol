import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'main.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  Future<void> login(WidgetRef ref) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool("isLoggedIn", true);

    ref.read(sessionProvider.notifier).state = true;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login EcoPatrol")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Login"),
          onPressed: () => login(ref),
        ),
      ),
    );
  }
}
