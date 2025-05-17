import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../home/components/subscription_banner.dart';
import 'components/favorites.dart';
import 'components/menu2.dart';
import 'components/menu3.dart';
import 'components/user_panel.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        surfaceTintColor: const Color(0xffF5F5F5),
        backgroundColor: const Color(0xffF5F5F5),
        leading: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 20, top: 10, bottom: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.asset(
              "assets/logo_white.png",
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          "Account",
          style: GoogleFonts.urbanist(
              fontSize: 18.sp,
              color: Colors.black,
              fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 24),
            child: InkWell(
              child: SvgPicture.asset("assets/icons/dots.svg"),
            ),
          )
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 24),
        child: Column(
          children: <Widget>[
            SubscriptionBanner(),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: UserPanel(),
            ),
            Menu1(),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Menu2(),
            ),
            Menu3(),
          ],
        ),
      ),
    );
  }
}
