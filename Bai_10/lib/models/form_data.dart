class FormData {
  String fullName;
  String email;
  String phone;
  List<String> channels;
  String gender;
  String country;
  int experience;
  DateTime? dateOfBirth;
  String cvFileName;
  List<String> skills;

  FormData({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    List<String>? channels,
    this.gender = '',
    this.country = 'Vietnam',
    this.experience = 0,
    this.dateOfBirth,
    this.cvFileName = 'No file selected',
    List<String>? skills,
  }) : channels = channels ?? [],
       skills = skills ?? [];

  void reset() {
    fullName = '';
    email = '';
    phone = '';
    channels = [];
    gender = '';
    country = 'Vietnam';
    experience = 0;
    dateOfBirth = null;
    cvFileName = 'No file selected';
    skills = [];
  }
}
