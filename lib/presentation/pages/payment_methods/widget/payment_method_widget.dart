import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:mood_tracker/constants/app_colors.dart';
//
// import '../../../models/card_model.dart';
//
//
// class PaymentMethodWidget extends StatelessWidget {
//   final CardInfo card;
//
//   const PaymentMethodWidget({super.key, required this.card, });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsetsDirectional.only(start: 20, right: 24, bottom: 15, top: 15),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//             width: 1,
//             color:
//             context.colors.onPrimary),
//         color: context.colors.onPrimary,
//       ),
//       child: Row(
//         spacing: 5,
//         children: [
//           //! Image:
//           CircleAvatar(
//             radius: 25,
//             backgroundImage: AssetImage(card.imageUrl),
//           ),
//
//           //! Name_email:
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 card.name,
//                 style: GoogleFonts.urbanist(
//                   fontWeight: FontWeight.w700,
//                   color: context.colors.scrim,
//                   fontSize: 18.sp,
//                 ),
//               ),
//               Text(
//                 card.email,
//                 style: GoogleFonts.urbanist(
//                   fontWeight: FontWeight.w400,
//                   color: context.colors.greyScale700,
//                   fontSize: 14.sp,
//                 ),
//               )
//             ],
//           ),
//
//           Text("Linked",style: GoogleFonts.urbanist(
//             fontWeight: FontWeight.w700,
//             color: context.colors.greyScale600,
//             fontSize: 15.sp,
//           ),),
//         ],
//       ),
//     );
//   }
// }
