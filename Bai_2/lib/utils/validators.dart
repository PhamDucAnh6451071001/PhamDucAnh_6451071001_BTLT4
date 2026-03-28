String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Tên không được để trống';
  }
  return null;
}

String? validateAge(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Tuổi bắt buộc';
  }
  final age = int.tryParse(value.trim());
  if (age == null) {
    return 'Tuổi phải là số nguyên';
  }
  if (age <= 0) {
    return 'Tuổi phải > 0';
  }
  return null;
}
