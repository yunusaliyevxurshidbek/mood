import 'package:flutter/material.dart';

class PersonalInfoModel {
  final String name;
  final String email;
  final String gender;
  final String birthDate;
  final String phoneNumber;
  final String? profilePhoto;

  PersonalInfoModel({
    required this.name,
    required this.email,
    required this.gender,
    required this.birthDate,
    required this.phoneNumber,
    this.profilePhoto,
  });

  PersonalInfoModel copyWith({
    String? name,
    String? email,
    String? gender,
    String? birthDate,
    String? phoneNumber,
    String? profilePhoto,
  }) {
    return PersonalInfoModel(
      name: name ?? this.name,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePhoto: profilePhoto ?? this.profilePhoto,
    );
  }

  factory PersonalInfoModel.fromMap(Map<String, dynamic> map) {
    return PersonalInfoModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      gender: map['gender'] ?? '',
      birthDate: map['birthDate'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      profilePhoto: map['profileImageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'gender': gender,
      'birthDate': birthDate,
      'phoneNumber': phoneNumber,
      'profilePhoto': profilePhoto,
    };
  }
}
