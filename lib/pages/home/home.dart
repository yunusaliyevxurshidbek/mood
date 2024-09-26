import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/pages/home/components/add_mood_btn.dart';
import 'package:mood_tracker/pages/home/components/mood_list_item.dart';
import 'package:mood_tracker/pages/home/components/mood_widget.dart';
import 'package:mood_tracker/pages/home/components/subscription_banner.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F5F5),
        leading: Padding(
          padding: const EdgeInsets.only(left: 20, top: 10, bottom: 5),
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
          "Home",
          style: GoogleFonts.urbanist(
              fontSize: 18.sp,
              color: Colors.black,
              fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: InkWell(
              child: SvgPicture.asset("assets/icons/search.svg"),
            ),
          )
        ],
      ),
      body: ListView.builder(
          itemCount: 1,
          padding: const EdgeInsets.only(left: 24, right: 24, top: 10),
          itemBuilder: (content, index) {
            return const Column(
              children: <Widget>[
                SubscriptionBanner(),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: MoodWidget(),
                ),
                MoodListItem()
              ],
            );
          }),
          floatingActionButton: const AddMoodButton(),
          
    );
  }
}
