class PersonalInfoModel {
  final String name;
  final String email;
  final String gender;

  PersonalInfoModel({
    required this.name,
    required this.email,
    required this.gender,
  });

  factory PersonalInfoModel.fromMap(Map<String, dynamic> map) {
    return PersonalInfoModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      gender: map['gender'] ?? '',
    );
  }
}
