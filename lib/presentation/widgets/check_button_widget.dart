
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/palindrome_provider.dart';

class CheckButton extends StatelessWidget {
  const CheckButton({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PalindromeProvider>(context, listen: true);

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: provider.isButtonEnabled
            ? () => provider.checkPalindrome()
            : null,
        child: const Text('Verificar'),
      ),
    );
  }
}
