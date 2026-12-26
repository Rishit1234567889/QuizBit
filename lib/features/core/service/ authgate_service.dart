import 'package:flutter/material.dart';
import 'package:quizbit/features/auth/screens/login.dart';
import 'package:quizbit/features/core/service/supabase_service.dart';

class AuthgateService extends StatelessWidget {
  final Widget nextScreen;
  const AuthgateService({super.key, required this.nextScreen});

  @override
  Widget build(BuildContext context) {
    final client = SupabaseService().client;
    final session = client.auth.currentSession;

    if (session != null) {
      // user is logged in
      return nextScreen!;
    } else {
      return LoginScreen();
    }
  }
}
