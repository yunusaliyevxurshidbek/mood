import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PhoneNumberPicker extends StatefulWidget {
  final String initialFlag;
  final String initialCode;

  const PhoneNumberPicker({
    super.key,
    this.initialFlag = '🇺🇸',
    this.initialCode = '+1',
  });

  @override
  State<PhoneNumberPicker> createState() => _PhoneNumberPickerState();
}

class _PhoneNumberPickerState extends State<PhoneNumberPicker> {
  late String selectedFlag;
  late String selectedCode;

  final List<Map<String, String>> countries = [
    {'flag': '🇺🇸', 'code': '+1'},
    {'flag': '🇺🇿', 'code': '+998'},
    {'flag': '🇬🇧', 'code': '+44'},
    {'flag': '🇩🇪', 'code': '+49'},
    {'flag': '🇹🇷', 'code': '+90'},
  ];

  @override
  void initState() {
    super.initState();
    selectedFlag = widget.initialFlag;
    selectedCode = widget.initialCode;
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return ListView(
          children: countries.map((country) {
            return ListTile(
              leading:
                  Text(country['flag']!, style: const TextStyle(fontSize: 24)),
              title: Text(country['code']!),
              onTap: () {
                setState(() {
                  selectedFlag = country['flag']!;
                  selectedCode = country['code']!;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showPicker(context),
      child: Row(
        children: [
          Text(selectedFlag, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_drop_down),
          Text(
            selectedCode,
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w600,
              color: const Color(0xFF212121),
              fontSize: 18.sp,
            ),
          ),
        ],
      ),
    );
  }
}
