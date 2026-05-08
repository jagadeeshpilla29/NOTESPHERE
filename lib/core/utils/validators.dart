class Validators {
  const Validators._();

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email is required';
    final expression = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!expression.hasMatch(text)) return 'Enter a valid email';
    return null;
  }

  static String? gmailEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email is required';
    final expression = RegExp(r'^[^@\s]+@gmail\.com$');
    if (!expression.hasMatch(text)) return 'Please enter a valid Gmail address';
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Password is required';
    if (text.length < 6) return 'Use at least 6 characters';
    return null;
  }

  static String? noteTitle(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Title is required';
    if (text.length < 3) return 'Keep the title at least 3 characters';
    return null;
  }
}
