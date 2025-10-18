import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'domain/use_cases/is_palindrome_use_case.dart';
import 'presentation/providers/palindrome_provider.dart';
import 'presentation/screens/palindrome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PalindromeProvider(IsPalindromeUseCase()),
      child: MaterialApp(
        title: 'Verificador de Palíndromos',
        theme: AppTheme.lightTheme,
        home: const PalindromeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}