import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/account/widgets/upgrade_plan/pages/summary_page.dart';

import '../../../../../../data/datasources/fake/card_data.dart';
import '../../../../../../data/models/card_model.dart';
import '../widgets/card_widget.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  CardInfo? selectedCard;

  callSubscriptionPages() {
    Navigator.pop(context);
  }

  callSummaryPage() {
    if (selectedCard == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Color(0xFFFFDAD6),
        content: Text(
          "Select a payment method!",
          style: GoogleFonts.urbanist(
            color: Color(0xFFBA1A1A),
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ));
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => SummaryPage(selectedCard: selectedCard!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        surfaceTintColor: const Color(0xffF5F5F5),
        backgroundColor: const Color(0xffF5F5F5),
        leading: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 24, top: 15, bottom: 15),
          child: GestureDetector(
            onTap: () {
              callSubscriptionPages();
            },
            child: SvgPicture.asset(
              "assets/icons/arrow_left_long.svg",
              fit: BoxFit.contain,
              width: 22,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          "Choose Payment Methods",
          style: GoogleFonts.urbanist(
              fontSize: 20.sp,
              color: const Color(0xff212121),
              height: 1.4,
              fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 24),
            child: InkWell(
              child: SvgPicture.asset("assets/icons/plus.svg"),
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsetsDirectional.only(
                start: 24, top: 24, bottom: 80),
            itemCount: CardData.cards.length,
            itemBuilder: (context, index) {
              final card = CardData.cards[index];
              return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCard = card;
                      });
                    },
                    child: CardWidget(
                      card: card,
                      isSelected: selectedCard == card,
                    ),
                  ));
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 16),
              color: Color(0xFFFFFFFF),
              child: GestureDetector(
                onTap: () {
                  callSummaryPage();
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: Color(0xFF81B44F),
                  ),
                  child: Text(
                    "Continue",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFFFFFF),
                      fontSize: 14.sp,
                    ),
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
