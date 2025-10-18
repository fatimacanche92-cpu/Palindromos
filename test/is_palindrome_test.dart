
import 'package:flutter_test/flutter_test.dart';
import 'package:fatima3/domain/use_cases/is_palindrome_use_case.dart';

void main() {
  late IsPalindromeUseCase isPalindromeUseCase;

  setUp(() {
    isPalindromeUseCase = IsPalindromeUseCase();
  });

  group('IsPalindromeUseCase', () {
    test('should return true for a simple palindrome word', () {
      // Arrange
      const word = 'reconocer';
      // Act
      final result = isPalindromeUseCase(word);
      // Assert
      expect(result, isTrue);
    });

    test('should return false for a non-palindrome word', () {
      // Arrange
      const word = 'casa';
      // Act
      final result = isPalindromeUseCase(word);
      // Assert
      expect(result, isFalse);
    });

    test('should return true for a palindrome phrase with spaces and mixed case', () {
      // Arrange
      const phrase = 'Anita lava la tina';
      // Act
      final result = isPalindromeUseCase(phrase);
      // Assert
      expect(result, isTrue);
    });

    test('should return true for a palindrome with numbers', () {
      // Arrange
      const phrase = '12321';
      // Act
      final result = isPalindromeUseCase(phrase);
      // Assert
      expect(result, isTrue);
    });

    test('should return false for an empty string', () {
      // Arrange
      const phrase = '';
      // Act
      final result = isPalindromeUseCase(phrase);
      // Assert
      expect(result, isFalse);
    });

    test('should return false for a string with only spaces', () {
      // Arrange
      const phrase = '   ';
      // Act
      final result = isPalindromeUseCase(phrase);
      // Assert
      expect(result, isFalse);
    });

     test('should return true for a complex palindrome phrase', () {
      // Arrange
      const phrase = 'A man, a plan, a canal: Panama';
      // Act
      final result = isPalindromeUseCase(phrase);
      // Assert
      expect(result, isTrue);
    });
  });
}
