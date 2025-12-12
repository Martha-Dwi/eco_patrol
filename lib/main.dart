import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'settings_screen.dart';

// Provider session login
final sessionProvider = StateProvider<bool>((ref) => false);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  final pref = await SharedPreferences.getInstance();
  final loggedIn = pref.getBool("isLoggedIn") ?? false;

  runApp(
    ProviderScope(
      overrides: [sessionProvider.overrideWith((ref) => loggedIn)],

      child: const EcoPatrol(),
    ),
  );
}

class EcoPatrol extends ConsumerWidget {
  const EcoPatrol({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(sessionProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedIn ? const DashboardPage() : const LoginScreen(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("EcoPatrol Dashboard")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Settings"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            );
          },
        ),
      ),
    );
  }
}
