
import 'package:flutter/material.dart';
import '../../domain/use_cases/is_palindrome_use_case.dart';

class PalindromeProvider extends ChangeNotifier {
  final IsPalindromeUseCase _isPalindromeUseCase;

  PalindromeProvider(this._isPalindromeUseCase);

  String _inputText = '';
  bool? _isPalindrome;
  String _validationError = '';

  String get inputText => _inputText;
  bool? get isPalindrome => _isPalindrome;
  String get validationError => _validationError;

  bool get isButtonEnabled => _inputText.isNotEmpty && _validationError.isEmpty;

  void validateInput(String text) {
    _inputText = text;
    final RegExp validChars = RegExp(r'^[a-zA-Z0-9\s]*$');
    if (validChars.hasMatch(text)) {
      _validationError = '';
    } else {
      _validationError = 'Solo se permiten letras, números y espacios.';
    }
    _isPalindrome = null;
    notifyListeners();
  }

  void checkPalindrome() {
    if (isButtonEnabled) {
      _isPalindrome = _isPalindromeUseCase(_inputText);
      notifyListeners();
    }
  }
}
