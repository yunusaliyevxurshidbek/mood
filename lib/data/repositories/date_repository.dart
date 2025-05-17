import 'package:flutter/material.dart';

class DateRepository {
  DateTime? _selectedDate;

  DateTime get selectedDate => _selectedDate ?? DateTime.now();

  void setSelectedDate(DateTime date) {
    _selectedDate = DateTime(date.year, date.month, date.day);
  }
}
