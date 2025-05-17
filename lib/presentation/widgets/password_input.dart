import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class PasswordInput extends StatelessWidget {
  final TextEditingController? controller;
  final String? text;
  final Function(String) onChanged;
  final Function(bool)? obscureText;

  const PasswordInput({
    super.key,
    this.text,
    required this.onChanged,
    this.controller,
    this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          text ?? "Password",
          style: GoogleFonts.urbanist(
              fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
              color: const Color(0xffE5E5E5),
              borderRadius: BorderRadius.circular(10)),
          child: TextField(
            controller: controller,
            textAlignVertical: TextAlignVertical.center,
            onChanged: onChanged,
            decoration: InputDecoration(
              prefixIcon: Padding(
                padding: const EdgeInsetsDirectional.only(
                    end: 10, top: 12, bottom: 12),
                child: SvgPicture.asset(
                  "assets/icons/lock.svg",
                  height: 24,
                ),
              ),
              hintText: "Password",
              hintStyle: GoogleFonts.urbanist(
                  fontSize: 14.sp, fontWeight: FontWeight.w500),
              contentPadding:
                  const EdgeInsetsDirectional.symmetric(horizontal: 10),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
            ),
          ),
        )
      ],
    );
  }
}
