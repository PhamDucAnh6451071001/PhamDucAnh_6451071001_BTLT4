String? validateRequired(String? value, String fieldName) {
  if (value == null || value.trim().isEmpty) {
    return 'Required field';
  }
  return null;
}

String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Required field';
  }
  if (value.trim().length < 2) {
    return 'Enter at least 2 characters';
  }
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Required field';
  }
  final regex = RegExp(r"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+");
  if (!regex.hasMatch(value.trim())) {
    return 'Invalid email format';
  }
  return null;
}

String? validatePhone(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Required field';
  }
  final digits = value.trim().replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.length < 8) {
    return 'Enter a valid phone number';
  }
  return null;
}

String formatDate(DateTime? date) {
  if (date == null) {
    return '';
  }
  return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}
