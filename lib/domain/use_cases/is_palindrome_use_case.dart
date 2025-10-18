
class IsPalindromeUseCase {
  bool call(String text) {
    if (text.trim().isEmpty) {
      return false;
    }
    final processedText = text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '');
    if (processedText.isEmpty) return false;
    final reversedText = processedText.split('').reversed.join('');
    return processedText == reversedText;
  }
}
