import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/account/widgets/upgrade_plan/pages/success_page.dart';

import '../../../../../../data/models/card_model.dart';
import '../widgets/upgrade_text.dart';

class SummaryPage extends StatefulWidget {
  final CardInfo selectedCard;
  const SummaryPage({super.key, required this.selectedCard});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  bool isCardSelected = false;

  callPaymentPage() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F5F5),
      appBar: AppBar(
        surfaceTintColor: Color(0xffF5F5F5),
        backgroundColor: Color(0xffF5F5F5),
        title: Text(
          "Review Summary",
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              color: const Color(0xff212121),
              height: 1.4,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 24, top: 15, bottom: 15),
          child: GestureDetector(
            onTap: () {
              callPaymentPage();
            },
            child: SvgPicture.asset(
              "assets/icons/arrow_left_long.svg",
              height: 28,
              width: 28,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 24, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(width: 1, color: Color(0xFFFFFFFF)),
                          ),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  Text(
                                    "Lumio Premium",
                                    style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 18.sp,
                                      color: Color(0xFF212121),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 30,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          r"$49.99",
                                          style: GoogleFonts.urbanist(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 30.sp,
                                            color: Color(0xFF212121),
                                          ),
                                        ),
                                        Text(
                                          " / year",
                                          style: GoogleFonts.urbanist(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15.sp,
                                            color: Color(0xFF212121),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Divider(
                                    thickness: 1,
                                    color: Color(0xFFEEEEEE),
                                  ),
                                  const UpgradeText(),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: 65,
                            height: 25,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xFF81B44F),
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(12),
                                bottomLeft: Radius.circular(10),
                              ),
                            ),
                            child: Text(
                              "Save 17%",
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                color: Color(0xFFFFFFFF),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Selected Payment Method",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF212121),
                        fontSize: 15.sp,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsetsDirectional.only(
                          start: 10, bottom: 12, top: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          width: 1,
                          color: isCardSelected
                              ? Color(0xFFff699c)
                              : Color(0xFFFFFFFF),
                        ),
                        color: Color(0xFFFFFFFF),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage:
                                AssetImage(widget.selectedCard.imageUrl),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.selectedCard.name,
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF212121),
                                  fontSize: 18.sp,
                                ),
                              ),
                              Text(
                                widget.selectedCard.email,
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF616161),
                                  fontSize: 14.sp,
                                ),
                              )
                            ],
                          ),
                          Spacer(),
                          TextButton(
                            onPressed: () {
                              callPaymentPage();
                            },
                            child: Text(
                              "Change",
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF81B44F),
                                fontSize: 15.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            color: Color(0xFFFFFFFF),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SuccessPage()),
                );
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: Color(0xFF81B44F)),
                child: Text(
                  "Confirm Payment",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFFFFFF),
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
