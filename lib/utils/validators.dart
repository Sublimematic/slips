class Validators {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email likhna zaroori hai';
    if (!v.contains('@') || !v.contains('.')) return 'Sahi email likhein';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password likhna zaroori hai';
    if (v.length < 6) return 'Kam se kam 6 characters chahiye';
    return null;
  }

  static String? required(String? value, String name) {
    if (value == null || value.trim().isEmpty) return '$name likhna zaroori hai';
    return null;
  }

  static String? phone(String? value) {
  final v = (value ?? '').replaceAll(' ', '');
  if (v.isEmpty) return 'Phone number likhna zaroori hai';
  if (!RegExp(r'^03\d{9}$').hasMatch(v)) return '03XXXXXXXXX (11 digits) likhein';
  return null;
}
}