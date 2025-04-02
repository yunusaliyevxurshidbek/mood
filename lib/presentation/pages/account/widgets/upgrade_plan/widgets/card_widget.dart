import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../data/models/card_model.dart';


class CardWidget extends StatelessWidget {
  final CardInfo card;
  final bool isSelected;

  const CardWidget({super.key, required this.card, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 24, bottom: 15, top: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            width: 1,
            color:
                isSelected ? Color(0xFF81B44F) : Color(0xFFFFFFFF)),
                color: Color(0xFFFFFFFF),
      ),
      child: Row(
        spacing: 5,
        children: [
          //! Image:
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(card.imageUrl),
          ),

          //! Name_email:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                card.name,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w700,
                  color:const Color(0xFF212121),
                  fontSize: 18.sp,
                ),
              ),
              Text(
                card.email,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF616161),
                  fontSize: 14.sp,
                ),
              )
            ],
          ),

          const Spacer(),

          isSelected
              ? SvgPicture.asset(
                  "assets/icons/confirm.svg",
                  height: 12,
                  width: 12,
                  color:Color(0xFF81B44F),
                )
              : const SizedBox(
                  height: 1,
                  width: 1,
                ),
        ],
      ),
    );
  }
}
