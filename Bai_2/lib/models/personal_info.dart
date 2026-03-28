enum Gender { male, female, other }

enum MaritalStatus { single, married, divorced }

class PersonalInfo {
  String name;
  int age;
  Gender gender;
  MaritalStatus status;
  double income;

  PersonalInfo({
    required this.name,
    required this.age,
    required this.gender,
    required this.status,
    required this.income,
  });

  String get genderLabel {
    switch (gender) {
      case Gender.male:
        return 'Nam';
      case Gender.female:
        return 'Nữ';
      case Gender.other:
        return 'Khác';
    }
  }

  String get statusLabel {
    switch (status) {
      case MaritalStatus.single:
        return 'Độc thân';
      case MaritalStatus.married:
        return 'Kết hôn';
      case MaritalStatus.divorced:
        return 'Ly hôn';
    }
  }
}
