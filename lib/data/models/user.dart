import 'package:flutter/material.dart';

class User {
  final String name;
  final String surname;
  final String? image;
  final String id;

  User(
      {required this.name,
      required this.surname,
      this.image,
      required this.id});
}
