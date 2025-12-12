import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'main.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> logout(WidgetRef ref) async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove("isLoggedIn");

    ref.read(sessionProvider.notifier).state = false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Logout"),
          onPressed: () => logout(ref),
        ),
      ),
    );
  }
}
