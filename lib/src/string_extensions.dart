extension StringExtensions on String {
  //  Validation
  bool get isEmail =>
      RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);

  bool get isPhone =>
      RegExp(r'^\+?\d{10,15}$').hasMatch(this);

  bool get isNumeric => RegExp(r'^-?[0-9]+$').hasMatch(this);

  bool get isAlphabetic => RegExp(r'^[a-zA-Z]+$').hasMatch(this);

  bool get isAlphanumeric => RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);

  bool get isUrl => Uri.tryParse(this)?.hasAbsolutePath ?? false;

  bool get isNullOrEmpty => trim().isEmpty;

  //  Casing
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String get toTitleCase =>
      split(' ').map((word) => word.capitalize).join(' ');

  String get camelCase =>
      split(RegExp(r'[\s_-]+')).map((w) => w.capitalize).join('').uncapitalize();

  String get snakeCase =>
      replaceAllMapped(RegExp(r'([a-z0-9])([A-Z])'),
              (m) => '${m[1]}_${m[2]}').toLowerCase();

  String get kebabCase => replaceAll(' ', '-').toLowerCase();

  String get reversed => split('').reversed.join();

  String uncapitalize() =>
      isEmpty ? this : '${this[0].toLowerCase()}${substring(1)}';

  // ✅ Trimming & Cleaning
  String removeWhitespace() => replaceAll(RegExp(r'\s+'), '');

  String removeNumbers() => replaceAll(RegExp(r'[0-9]'), '');

  String removeSpecialChars() =>
      replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '');

  String onlyNumbers() => replaceAll(RegExp(r'[^0-9]'), '');

  String onlyLetters() => replaceAll(RegExp(r'[^a-zA-Z]'), '');

  // ✅ Shortening
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength) + suffix;
  }

  String ellipsis(int maxLength) =>
      length <= maxLength ? this : '${substring(0, maxLength)}…';

  //  Conversions
  int? toInt() => int.tryParse(this);
  double? toDouble() => double.tryParse(this);

  bool toBool() {
    final lower = toLowerCase();
    if (['true', 'yes', '1'].contains(lower)) return true;
    if (['false', 'no', '0'].contains(lower)) return false;
    throw FormatException("Cannot convert $this to bool");
  }

  //  Repetitions
  String repeat(int times) => List.filled(times, this).join();

  //  Masking (useful for phone/email)
  String mask({int start = 2, int end = 2, String maskChar = '*'}) {
    if (length <= start + end) return this;
    return substring(0, start) +
        List.filled(length - (start + end), maskChar).join() +
        substring(length - end);
  }

  // Palindrome check
  bool get isPalindrome {
    final cleaned = toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleaned == cleaned.split('').reversed.join();
  }

  //  Word helpers
  List<String> get words =>
      trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

  int get wordCount => words.length;

  int get charCount => length;
}
