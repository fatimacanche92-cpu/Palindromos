
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/palindrome_provider.dart';

class ResultWidget extends StatelessWidget {
  const ResultWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PalindromeProvider>(context);
    final isPalindrome = provider.isPalindrome;

    if (isPalindrome == null) {
      return const SizedBox.shrink();
    }

    final message = isPalindrome
        ? '¡Es un palíndromo!'
        : 'No es un palíndromo.';
    final icon = isPalindrome ? Icons.check_circle : Icons.cancel;
    final color = isPalindrome ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(width: 10),
          Text(
            message,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
