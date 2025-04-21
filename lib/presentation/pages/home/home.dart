import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../core/services/logout.dart';
import '../account/components/subscription_banner.dart';
import 'components/add_mood_btn.dart';
import 'components/mood_list_item.dart';
import 'components/mood_widget.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colors.onSecondary,
        surfaceTintColor: context.colors.onSecondary,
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
            return  Column(
              children: <Widget>[
                SubscriptionBanner(),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: MoodWidget(),
                ),
                MoodListItem(),
                ElevatedButton(
                    onPressed: () {
                      logoutOnStartup();
                      context.go("/auth");

                    },
                    child: const Text("Logout"),
                )

              ],
            );
          }),
          floatingActionButton: const AddMoodButton(),
          
    );
  }
}
