
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/palindrome_provider.dart';

class TextInputWidget extends StatelessWidget {
  const TextInputWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PalindromeProvider>(context, listen: true);

    return TextField(
      onChanged: (value) {
        provider.validateInput(value);
      },
      decoration: InputDecoration(
        hintText: 'Introduce una palabra o frase',
        errorText: provider.validationError.isNotEmpty ? provider.validationError : null,
      ),
    );
  }
}
