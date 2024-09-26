import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  late TabController _tabController;
  final PageController _pageController = PageController(
      initialPage:
          (DateTime.now().year - 2024) * 12 + DateTime.now().month - 1);

  DateTime _currentMonth = DateTime.now();

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();

    _tabController.dispose();
  }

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
            "Calendar",
            style: GoogleFonts.urbanist(
                fontSize: 18.sp,
                color: Colors.black,
                fontWeight: FontWeight.w600),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24),
              child: InkWell(
                child: SvgPicture.asset("assets/icons/dots.svg"),
              ),
            )
          ],
          bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: SizedBox(
                width: 1.sw - 48,
                child: TabBar(
                    indicatorColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerHeight: 0,
                    padding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.zero,
                    onTap: (value) {
                      setState(() {
                        currentIndex = value;
                      });
                    },
                    controller: _tabController,
                    tabs: [
                      Tab(
                        child: Container(
                          width: 0.5.sw - 24,
                          height: 42,
                          decoration: BoxDecoration(
                              color: currentIndex == 0
                                  ? LightMode.main
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8)),
                          alignment: Alignment.center,
                          child: Text(
                            "Monthly",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: currentIndex == 0
                                    ? Colors.white
                                    : const Color(0xff212121),
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      Tab(
                        child: Container(
                          width: 0.5.sw - 24,
                          height: 42,
                          decoration: BoxDecoration(
                              color: currentIndex == 1
                                  ? LightMode.main
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8)),
                          alignment: Alignment.center,
                          child: Text(
                            "Year in Pixels",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: currentIndex == 1
                                    ? Colors.white
                                    : const Color(0xff212121),
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ]),
              )),
        ),
        body: TabBarView(controller: _tabController, children: <Widget>[
          Container(
            width: 1.sw - 48,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        if (_pageController.page! > 0) {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      child: Icon(Icons.keyboard_arrow_left, size: 28.sp),
                    ),
                    Text(
                      "${DateFormat('MMMM').format(_currentMonth)}, ${_currentMonth.year}",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                          color: const Color(0xff212121),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        });
                      },
                      child: Icon(
                        Icons.keyboard_arrow_right,
                        size: 28.sp,
                      ),
                    )
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Divider(
                    color: Color(0xffEEEEEE),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      SizedBox(
                        width: (1.sw - 80) / 7,
                        child: Text(
                          "Mon",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp, fontWeight: FontWeight.w600),
                        ),
                      ),
                      SizedBox(
                          width: (1.sw - 80) / 7,
                          child: Text(
                            "Tue",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                                fontSize: 12.sp, fontWeight: FontWeight.w600),
                          )),
                      SizedBox(
                          width: (1.sw - 80) / 7,
                          child: Text(
                            "Wed",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                                fontSize: 12.sp, fontWeight: FontWeight.w600),
                          )),
                      SizedBox(
                          width: (1.sw - 80) / 7,
                          child: Text(
                            "Thu",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                                fontSize: 12.sp, fontWeight: FontWeight.w600),
                          )),
                      SizedBox(
                          width: (1.sw - 80) / 7,
                          child: Text(
                            "Fri",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                                fontSize: 12.sp, fontWeight: FontWeight.w600),
                          )),
                      SizedBox(
                          width: (1.sw - 80) / 7,
                          child: Text(
                            "Sat",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                                fontSize: 12.sp, fontWeight: FontWeight.w600),
                          )),
                      SizedBox(
                          width: (1.sw - 80) / 7,
                          child: Text(
                            "Sun",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                                fontSize: 12.sp, fontWeight: FontWeight.w600),
                          ))
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentMonth = DateTime(2024, index + 1, 1);
                      });
                    },
                    itemCount: 12 * 10,
                    itemBuilder: (context, pageIndex) {
                      DateTime month =
                          DateTime(_currentMonth.year, (pageIndex % 12) + 1, 1);
                      return buildCalendar(month);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    "Tap mood to see more details",
                    style: GoogleFonts.urbanist(
                        fontSize: 12.sp,
                        color: const Color(0xff616161),
                        fontWeight: FontWeight.w500),
                  ),
                )
              ],
            ),
          ),
          Container(
            width: 1.sw - 48,
            height: 1.sh,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        if (_pageController.page! > 0) {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      child: Icon(Icons.keyboard_arrow_left, size: 28.sp),
                    ),
                    Text(
                      "${_currentMonth.year}",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                          color: const Color(0xff212121),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        });
                      },
                      child: Icon(
                        Icons.keyboard_arrow_right,
                        size: 28.sp,
                      ),
                    )
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Divider(
                    color: Color(0xffEEEEEE),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(
                      width: 30,
                      height: 22,
                    ),
                    SizedBox(
                      width: 20,
                      height: 22,
                      child: Text(
                        "J",
                        style: GoogleFonts.urbanist(
                            fontSize: 12.sp,
                            color: const Color(0xff616161),
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "F",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "M",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "A",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "M",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "J",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "J",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "A",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "S",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "O",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "N",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        )),
                    SizedBox(
                        width: 20,
                        height: 22,
                        child: Text(
                          "D",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500),
                        ))
                  ],
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentMonth = DateTime(2024, index + 1, 1);
                      });
                    },
                    itemCount: 10,
                    itemBuilder: (context, pageIndex) {
                      DateTime year =
                          DateTime(_currentMonth.year + pageIndex, 1, 1);
                      return buildYearCalendar(year);
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Divider(
                    color: Color(0xffEEEEEE),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            "60",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: const Color(0xff212121),
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        SvgPicture.string(
                          '<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg"> <path d="M34.1011 45.3926C45.9193 39.8115 50.9756 25.7066 45.3945 13.8883C39.8135 2.0701 25.7085 -2.98614 13.8903 2.59491C2.07205 8.17597 -2.98419 22.2809 2.59687 34.0991C8.17792 45.9174 22.2828 50.9736 34.1011 45.3926Z" fill="#FAC2C2"/> <path d="M24 0.667572C36.8862 0.667572 47.3324 11.1138 47.3324 24C47.3324 36.8862 36.8862 47.3324 24 47.3324C11.1138 47.3324 0.66757 36.8862 0.66757 24C0.66757 11.1138 11.1138 0.667572 24 0.667572ZM24 0C10.7664 0 0 10.7664 0 24C0 37.2336 10.7664 48 24 48C37.2336 48 48 37.2336 48 24C48 10.7664 37.2336 0 24 0Z" fill="#8A1C13"/> <path d="M23.8676 0.667969C14.2262 0.667969 5.95241 6.51641 2.39577 14.8586C1.97317 16.6156 1.74316 18.4478 1.74316 20.3346C1.74316 33.2207 12.1894 43.667 25.0756 43.667C34.717 43.667 42.9912 37.8185 46.5474 29.4763C46.97 27.7193 47.2 25.8872 47.2 24.0008C47.2 11.1142 36.7538 0.667969 23.8676 0.667969Z" fill="#FAFFEA"/> <path d="M10.0435 30.7447C13.1442 30.7447 15.6578 29.3903 15.6578 27.7195C15.6578 26.0488 13.1442 24.6943 10.0435 24.6943C6.94282 24.6943 4.4292 26.0488 4.4292 27.7195C4.4292 29.3903 6.94282 30.7447 10.0435 30.7447Z" fill="#FF8E63"/> <path d="M36.6876 30.7447C39.7883 30.7447 42.3019 29.3903 42.3019 27.7195C42.3019 26.0488 39.7883 24.6943 36.6876 24.6943C33.5869 24.6943 31.0732 26.0488 31.0732 27.7195C31.0732 29.3903 33.5869 30.7447 36.6876 30.7447Z" fill="#FF8E63"/> <path d="M13.6627 25.5145C13.0546 26.3945 12.4465 27.2748 11.8384 28.1548C11.6671 28.4028 11.7845 28.803 12.0444 28.9402C12.3369 29.0947 12.6473 28.9985 12.8298 28.7341C13.4379 27.8541 14.046 26.9741 14.6541 26.0938C14.8254 25.8458 14.708 25.4457 14.448 25.3084C14.1556 25.1539 13.8456 25.2501 13.6627 25.5145Z" fill="#8A1C13"/> <path d="M10.5017 25.1997C9.93583 26.0572 9.36998 26.9148 8.80451 27.7727C8.63883 28.024 8.74654 28.4186 9.01058 28.5581C9.29817 28.7099 9.61906 28.6202 9.79595 28.352C10.3618 27.4944 10.9276 26.6369 11.4935 25.779C11.6592 25.5276 11.5515 25.1331 11.2874 24.9936C10.9995 24.8417 10.6786 24.9315 10.5017 25.1997Z" fill="#8A1C13"/> <path d="M8.5493 24.6615C8.09902 25.2124 7.64836 25.7629 7.19808 26.3138C7.09897 26.4353 7.02979 26.5572 7.02979 26.7199C7.02979 26.8606 7.09224 27.0289 7.19808 27.1261C7.30766 27.2267 7.45127 27.3011 7.60386 27.2944C7.74709 27.288 7.91502 27.242 8.01001 27.1261C8.46029 26.5752 8.91095 26.0247 9.36123 25.4738C9.46034 25.3526 9.52953 25.2303 9.52953 25.0677C9.52953 24.927 9.46707 24.7587 9.36123 24.6619C9.25165 24.5613 9.10804 24.4869 8.95508 24.4936C8.81184 24.4999 8.64392 24.5459 8.5493 24.6615Z" fill="#8A1C13"/> <path d="M32.0368 26.0951C32.6449 26.9751 33.253 27.8555 33.8611 28.7355C34.0312 28.9819 34.3723 29.1181 34.6465 28.9415C34.8918 28.7833 35.035 28.4202 34.8525 28.1562C34.2444 27.2762 33.6363 26.3958 33.0282 25.5158C32.8577 25.2693 32.517 25.1328 32.2428 25.3097C31.9975 25.4676 31.8539 25.8307 32.0368 26.0951Z" fill="#8A1C13"/> <path d="M35.1971 25.7793C35.763 26.6368 36.3288 27.4944 36.8943 28.3523C37.0596 28.6025 37.4093 28.7327 37.6797 28.5584C37.9295 28.3972 38.0627 28.0412 37.8858 27.773C37.3199 26.9155 36.7541 26.0575 36.1882 25.2C36.0233 24.9498 35.6732 24.8196 35.4028 24.9939C35.1534 25.1547 35.0202 25.5111 35.1971 25.7793Z" fill="#8A1C13"/> <path d="M37.3295 25.4738C37.7798 26.0247 38.2304 26.5752 38.6807 27.126C38.7682 27.2334 38.9541 27.2943 39.0865 27.2943C39.2275 27.2943 39.3954 27.2319 39.4926 27.126C39.5932 27.0165 39.6677 26.8729 39.6609 26.7199C39.6538 26.5595 39.5944 26.4379 39.4926 26.3137C39.0423 25.7629 38.5917 25.2123 38.1414 24.6615C38.0539 24.5541 37.868 24.4932 37.7356 24.4932C37.5946 24.4932 37.4267 24.5556 37.3299 24.6615C37.2293 24.771 37.1548 24.9147 37.1616 25.0672C37.1683 25.2284 37.2281 25.35 37.3295 25.4738Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M9.94245 12.9911C10.2137 12.9185 10.5031 12.9934 10.705 13.1884L19.5095 21.6911C19.7129 21.8876 19.7975 22.1769 19.7319 22.452C19.6663 22.7272 19.4603 22.9473 19.19 23.0308L18.9537 22.2665C19.19 23.0308 19.1897 23.0309 19.1893 23.031L19.1882 23.0314L19.1853 23.0323L19.176 23.0351C19.1726 23.0361 19.1686 23.0373 19.1641 23.0387C19.1584 23.0404 19.1518 23.0423 19.1444 23.0445C19.1176 23.0524 19.0793 23.0635 19.0306 23.077C18.9333 23.1042 18.7937 23.1414 18.619 23.1839C18.27 23.2686 17.7779 23.3747 17.1988 23.4616C16.0542 23.6334 14.5104 23.7396 13.0506 23.4162C11.5746 23.0893 10.1085 22.3007 9.30983 20.6359C8.52839 19.007 8.47073 16.7079 9.38039 13.5429C9.45794 13.2731 9.67125 13.0637 9.94245 12.9911ZM17.3375 21.8179L10.5881 15.2998C10.1155 17.5356 10.2985 18.9977 10.7524 19.9439C11.2727 21.0283 12.229 21.5954 13.3967 21.8541C14.5806 22.1164 15.9019 22.0383 16.9614 21.8793C17.0919 21.8597 17.2176 21.8391 17.3375 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M36.7488 12.9911C37.02 13.0637 37.2333 13.2731 37.3108 13.5429C38.2205 16.7079 38.1628 19.007 37.3814 20.6359C36.5828 22.3007 35.1166 23.0893 33.6406 23.4162C32.1809 23.7396 30.637 23.6334 29.4924 23.4616C28.9134 23.3747 28.4212 23.2686 28.0722 23.1839C27.8975 23.1414 27.758 23.1042 27.6606 23.077C27.6119 23.0635 27.5737 23.0524 27.5468 23.0445C27.5334 23.0406 27.5228 23.0374 27.5152 23.0351L27.5059 23.0323L27.503 23.0314L27.502 23.031C27.5015 23.0309 27.5012 23.0308 27.7375 22.2665L27.5012 23.0308C27.231 22.9473 27.0249 22.7272 26.9593 22.452C26.8937 22.1769 26.9783 21.8876 27.1818 21.6911L35.9862 13.1884C36.1882 12.9934 36.4776 12.9185 36.7488 12.9911ZM29.3537 21.8179C29.4737 21.8391 29.5993 21.8597 29.7299 21.8793C30.7894 22.0383 32.1106 22.1164 33.2946 21.8541C34.4623 21.5954 35.4186 21.0283 35.9388 19.9439C36.3927 18.9977 36.5757 17.5356 36.1031 15.2998L29.3537 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M24.0424 22.3668C24.3034 22.3461 24.5581 22.4545 24.7241 22.6569L26.6479 25.0026L27.9311 24.1085C28.1756 23.9382 28.4945 23.9179 28.7587 24.0558C29.0228 24.1937 29.1885 24.467 29.1885 24.7649V29.2708C29.1885 29.7126 28.8303 30.0708 28.3885 30.0708H19.9094C19.4675 30.0708 19.1094 29.7126 19.1094 29.2708V24.7889C19.1094 24.5095 19.2552 24.2503 19.494 24.1052C19.7327 23.9601 20.0299 23.9501 20.2779 24.0788L22.0934 25.0212L23.4149 22.7605C23.547 22.5345 23.7814 22.3874 24.0424 22.3668ZM24.216 24.5605L23.0908 26.4855C22.8757 26.8535 22.4099 26.9882 22.0316 26.7918L20.7094 26.1055V28.4708H27.5885V26.2973L26.9556 26.7382C26.613 26.9768 26.1445 26.9119 25.8797 26.5891L24.216 24.5605Z" fill="#8A1C13"/> </svg>',
                          width: 48,
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            "60",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: const Color(0xff212121),
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        SvgPicture.string(
                          '<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg"> <path d="M34.1011 45.3926C45.9193 39.8115 50.9756 25.7066 45.3945 13.8883C39.8135 2.0701 25.7085 -2.98614 13.8903 2.59491C2.07205 8.17597 -2.98419 22.2809 2.59687 34.0991C8.17792 45.9174 22.2828 50.9736 34.1011 45.3926Z" fill="#FAC2C2"/> <path d="M24 0.667572C36.8862 0.667572 47.3324 11.1138 47.3324 24C47.3324 36.8862 36.8862 47.3324 24 47.3324C11.1138 47.3324 0.66757 36.8862 0.66757 24C0.66757 11.1138 11.1138 0.667572 24 0.667572ZM24 0C10.7664 0 0 10.7664 0 24C0 37.2336 10.7664 48 24 48C37.2336 48 48 37.2336 48 24C48 10.7664 37.2336 0 24 0Z" fill="#8A1C13"/> <path d="M23.8676 0.667969C14.2262 0.667969 5.95241 6.51641 2.39577 14.8586C1.97317 16.6156 1.74316 18.4478 1.74316 20.3346C1.74316 33.2207 12.1894 43.667 25.0756 43.667C34.717 43.667 42.9912 37.8185 46.5474 29.4763C46.97 27.7193 47.2 25.8872 47.2 24.0008C47.2 11.1142 36.7538 0.667969 23.8676 0.667969Z" fill="#FAFFEA"/> <path d="M10.0435 30.7447C13.1442 30.7447 15.6578 29.3903 15.6578 27.7195C15.6578 26.0488 13.1442 24.6943 10.0435 24.6943C6.94282 24.6943 4.4292 26.0488 4.4292 27.7195C4.4292 29.3903 6.94282 30.7447 10.0435 30.7447Z" fill="#FF8E63"/> <path d="M36.6876 30.7447C39.7883 30.7447 42.3019 29.3903 42.3019 27.7195C42.3019 26.0488 39.7883 24.6943 36.6876 24.6943C33.5869 24.6943 31.0732 26.0488 31.0732 27.7195C31.0732 29.3903 33.5869 30.7447 36.6876 30.7447Z" fill="#FF8E63"/> <path d="M13.6627 25.5145C13.0546 26.3945 12.4465 27.2748 11.8384 28.1548C11.6671 28.4028 11.7845 28.803 12.0444 28.9402C12.3369 29.0947 12.6473 28.9985 12.8298 28.7341C13.4379 27.8541 14.046 26.9741 14.6541 26.0938C14.8254 25.8458 14.708 25.4457 14.448 25.3084C14.1556 25.1539 13.8456 25.2501 13.6627 25.5145Z" fill="#8A1C13"/> <path d="M10.5017 25.1997C9.93583 26.0572 9.36998 26.9148 8.80451 27.7727C8.63883 28.024 8.74654 28.4186 9.01058 28.5581C9.29817 28.7099 9.61906 28.6202 9.79595 28.352C10.3618 27.4944 10.9276 26.6369 11.4935 25.779C11.6592 25.5276 11.5515 25.1331 11.2874 24.9936C10.9995 24.8417 10.6786 24.9315 10.5017 25.1997Z" fill="#8A1C13"/> <path d="M8.5493 24.6615C8.09902 25.2124 7.64836 25.7629 7.19808 26.3138C7.09897 26.4353 7.02979 26.5572 7.02979 26.7199C7.02979 26.8606 7.09224 27.0289 7.19808 27.1261C7.30766 27.2267 7.45127 27.3011 7.60386 27.2944C7.74709 27.288 7.91502 27.242 8.01001 27.1261C8.46029 26.5752 8.91095 26.0247 9.36123 25.4738C9.46034 25.3526 9.52953 25.2303 9.52953 25.0677C9.52953 24.927 9.46707 24.7587 9.36123 24.6619C9.25165 24.5613 9.10804 24.4869 8.95508 24.4936C8.81184 24.4999 8.64392 24.5459 8.5493 24.6615Z" fill="#8A1C13"/> <path d="M32.0368 26.0951C32.6449 26.9751 33.253 27.8555 33.8611 28.7355C34.0312 28.9819 34.3723 29.1181 34.6465 28.9415C34.8918 28.7833 35.035 28.4202 34.8525 28.1562C34.2444 27.2762 33.6363 26.3958 33.0282 25.5158C32.8577 25.2693 32.517 25.1328 32.2428 25.3097C31.9975 25.4676 31.8539 25.8307 32.0368 26.0951Z" fill="#8A1C13"/> <path d="M35.1971 25.7793C35.763 26.6368 36.3288 27.4944 36.8943 28.3523C37.0596 28.6025 37.4093 28.7327 37.6797 28.5584C37.9295 28.3972 38.0627 28.0412 37.8858 27.773C37.3199 26.9155 36.7541 26.0575 36.1882 25.2C36.0233 24.9498 35.6732 24.8196 35.4028 24.9939C35.1534 25.1547 35.0202 25.5111 35.1971 25.7793Z" fill="#8A1C13"/> <path d="M37.3295 25.4738C37.7798 26.0247 38.2304 26.5752 38.6807 27.126C38.7682 27.2334 38.9541 27.2943 39.0865 27.2943C39.2275 27.2943 39.3954 27.2319 39.4926 27.126C39.5932 27.0165 39.6677 26.8729 39.6609 26.7199C39.6538 26.5595 39.5944 26.4379 39.4926 26.3137C39.0423 25.7629 38.5917 25.2123 38.1414 24.6615C38.0539 24.5541 37.868 24.4932 37.7356 24.4932C37.5946 24.4932 37.4267 24.5556 37.3299 24.6615C37.2293 24.771 37.1548 24.9147 37.1616 25.0672C37.1683 25.2284 37.2281 25.35 37.3295 25.4738Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M9.94245 12.9911C10.2137 12.9185 10.5031 12.9934 10.705 13.1884L19.5095 21.6911C19.7129 21.8876 19.7975 22.1769 19.7319 22.452C19.6663 22.7272 19.4603 22.9473 19.19 23.0308L18.9537 22.2665C19.19 23.0308 19.1897 23.0309 19.1893 23.031L19.1882 23.0314L19.1853 23.0323L19.176 23.0351C19.1726 23.0361 19.1686 23.0373 19.1641 23.0387C19.1584 23.0404 19.1518 23.0423 19.1444 23.0445C19.1176 23.0524 19.0793 23.0635 19.0306 23.077C18.9333 23.1042 18.7937 23.1414 18.619 23.1839C18.27 23.2686 17.7779 23.3747 17.1988 23.4616C16.0542 23.6334 14.5104 23.7396 13.0506 23.4162C11.5746 23.0893 10.1085 22.3007 9.30983 20.6359C8.52839 19.007 8.47073 16.7079 9.38039 13.5429C9.45794 13.2731 9.67125 13.0637 9.94245 12.9911ZM17.3375 21.8179L10.5881 15.2998C10.1155 17.5356 10.2985 18.9977 10.7524 19.9439C11.2727 21.0283 12.229 21.5954 13.3967 21.8541C14.5806 22.1164 15.9019 22.0383 16.9614 21.8793C17.0919 21.8597 17.2176 21.8391 17.3375 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M36.7488 12.9911C37.02 13.0637 37.2333 13.2731 37.3108 13.5429C38.2205 16.7079 38.1628 19.007 37.3814 20.6359C36.5828 22.3007 35.1166 23.0893 33.6406 23.4162C32.1809 23.7396 30.637 23.6334 29.4924 23.4616C28.9134 23.3747 28.4212 23.2686 28.0722 23.1839C27.8975 23.1414 27.758 23.1042 27.6606 23.077C27.6119 23.0635 27.5737 23.0524 27.5468 23.0445C27.5334 23.0406 27.5228 23.0374 27.5152 23.0351L27.5059 23.0323L27.503 23.0314L27.502 23.031C27.5015 23.0309 27.5012 23.0308 27.7375 22.2665L27.5012 23.0308C27.231 22.9473 27.0249 22.7272 26.9593 22.452C26.8937 22.1769 26.9783 21.8876 27.1818 21.6911L35.9862 13.1884C36.1882 12.9934 36.4776 12.9185 36.7488 12.9911ZM29.3537 21.8179C29.4737 21.8391 29.5993 21.8597 29.7299 21.8793C30.7894 22.0383 32.1106 22.1164 33.2946 21.8541C34.4623 21.5954 35.4186 21.0283 35.9388 19.9439C36.3927 18.9977 36.5757 17.5356 36.1031 15.2998L29.3537 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M24.0424 22.3668C24.3034 22.3461 24.5581 22.4545 24.7241 22.6569L26.6479 25.0026L27.9311 24.1085C28.1756 23.9382 28.4945 23.9179 28.7587 24.0558C29.0228 24.1937 29.1885 24.467 29.1885 24.7649V29.2708C29.1885 29.7126 28.8303 30.0708 28.3885 30.0708H19.9094C19.4675 30.0708 19.1094 29.7126 19.1094 29.2708V24.7889C19.1094 24.5095 19.2552 24.2503 19.494 24.1052C19.7327 23.9601 20.0299 23.9501 20.2779 24.0788L22.0934 25.0212L23.4149 22.7605C23.547 22.5345 23.7814 22.3874 24.0424 22.3668ZM24.216 24.5605L23.0908 26.4855C22.8757 26.8535 22.4099 26.9882 22.0316 26.7918L20.7094 26.1055V28.4708H27.5885V26.2973L26.9556 26.7382C26.613 26.9768 26.1445 26.9119 25.8797 26.5891L24.216 24.5605Z" fill="#8A1C13"/> </svg>',
                          width: 48,
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            "60",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: const Color(0xff212121),
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        SvgPicture.string(
                          '<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg"> <path d="M34.1011 45.3926C45.9193 39.8115 50.9756 25.7066 45.3945 13.8883C39.8135 2.0701 25.7085 -2.98614 13.8903 2.59491C2.07205 8.17597 -2.98419 22.2809 2.59687 34.0991C8.17792 45.9174 22.2828 50.9736 34.1011 45.3926Z" fill="#FAC2C2"/> <path d="M24 0.667572C36.8862 0.667572 47.3324 11.1138 47.3324 24C47.3324 36.8862 36.8862 47.3324 24 47.3324C11.1138 47.3324 0.66757 36.8862 0.66757 24C0.66757 11.1138 11.1138 0.667572 24 0.667572ZM24 0C10.7664 0 0 10.7664 0 24C0 37.2336 10.7664 48 24 48C37.2336 48 48 37.2336 48 24C48 10.7664 37.2336 0 24 0Z" fill="#8A1C13"/> <path d="M23.8676 0.667969C14.2262 0.667969 5.95241 6.51641 2.39577 14.8586C1.97317 16.6156 1.74316 18.4478 1.74316 20.3346C1.74316 33.2207 12.1894 43.667 25.0756 43.667C34.717 43.667 42.9912 37.8185 46.5474 29.4763C46.97 27.7193 47.2 25.8872 47.2 24.0008C47.2 11.1142 36.7538 0.667969 23.8676 0.667969Z" fill="#FAFFEA"/> <path d="M10.0435 30.7447C13.1442 30.7447 15.6578 29.3903 15.6578 27.7195C15.6578 26.0488 13.1442 24.6943 10.0435 24.6943C6.94282 24.6943 4.4292 26.0488 4.4292 27.7195C4.4292 29.3903 6.94282 30.7447 10.0435 30.7447Z" fill="#FF8E63"/> <path d="M36.6876 30.7447C39.7883 30.7447 42.3019 29.3903 42.3019 27.7195C42.3019 26.0488 39.7883 24.6943 36.6876 24.6943C33.5869 24.6943 31.0732 26.0488 31.0732 27.7195C31.0732 29.3903 33.5869 30.7447 36.6876 30.7447Z" fill="#FF8E63"/> <path d="M13.6627 25.5145C13.0546 26.3945 12.4465 27.2748 11.8384 28.1548C11.6671 28.4028 11.7845 28.803 12.0444 28.9402C12.3369 29.0947 12.6473 28.9985 12.8298 28.7341C13.4379 27.8541 14.046 26.9741 14.6541 26.0938C14.8254 25.8458 14.708 25.4457 14.448 25.3084C14.1556 25.1539 13.8456 25.2501 13.6627 25.5145Z" fill="#8A1C13"/> <path d="M10.5017 25.1997C9.93583 26.0572 9.36998 26.9148 8.80451 27.7727C8.63883 28.024 8.74654 28.4186 9.01058 28.5581C9.29817 28.7099 9.61906 28.6202 9.79595 28.352C10.3618 27.4944 10.9276 26.6369 11.4935 25.779C11.6592 25.5276 11.5515 25.1331 11.2874 24.9936C10.9995 24.8417 10.6786 24.9315 10.5017 25.1997Z" fill="#8A1C13"/> <path d="M8.5493 24.6615C8.09902 25.2124 7.64836 25.7629 7.19808 26.3138C7.09897 26.4353 7.02979 26.5572 7.02979 26.7199C7.02979 26.8606 7.09224 27.0289 7.19808 27.1261C7.30766 27.2267 7.45127 27.3011 7.60386 27.2944C7.74709 27.288 7.91502 27.242 8.01001 27.1261C8.46029 26.5752 8.91095 26.0247 9.36123 25.4738C9.46034 25.3526 9.52953 25.2303 9.52953 25.0677C9.52953 24.927 9.46707 24.7587 9.36123 24.6619C9.25165 24.5613 9.10804 24.4869 8.95508 24.4936C8.81184 24.4999 8.64392 24.5459 8.5493 24.6615Z" fill="#8A1C13"/> <path d="M32.0368 26.0951C32.6449 26.9751 33.253 27.8555 33.8611 28.7355C34.0312 28.9819 34.3723 29.1181 34.6465 28.9415C34.8918 28.7833 35.035 28.4202 34.8525 28.1562C34.2444 27.2762 33.6363 26.3958 33.0282 25.5158C32.8577 25.2693 32.517 25.1328 32.2428 25.3097C31.9975 25.4676 31.8539 25.8307 32.0368 26.0951Z" fill="#8A1C13"/> <path d="M35.1971 25.7793C35.763 26.6368 36.3288 27.4944 36.8943 28.3523C37.0596 28.6025 37.4093 28.7327 37.6797 28.5584C37.9295 28.3972 38.0627 28.0412 37.8858 27.773C37.3199 26.9155 36.7541 26.0575 36.1882 25.2C36.0233 24.9498 35.6732 24.8196 35.4028 24.9939C35.1534 25.1547 35.0202 25.5111 35.1971 25.7793Z" fill="#8A1C13"/> <path d="M37.3295 25.4738C37.7798 26.0247 38.2304 26.5752 38.6807 27.126C38.7682 27.2334 38.9541 27.2943 39.0865 27.2943C39.2275 27.2943 39.3954 27.2319 39.4926 27.126C39.5932 27.0165 39.6677 26.8729 39.6609 26.7199C39.6538 26.5595 39.5944 26.4379 39.4926 26.3137C39.0423 25.7629 38.5917 25.2123 38.1414 24.6615C38.0539 24.5541 37.868 24.4932 37.7356 24.4932C37.5946 24.4932 37.4267 24.5556 37.3299 24.6615C37.2293 24.771 37.1548 24.9147 37.1616 25.0672C37.1683 25.2284 37.2281 25.35 37.3295 25.4738Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M9.94245 12.9911C10.2137 12.9185 10.5031 12.9934 10.705 13.1884L19.5095 21.6911C19.7129 21.8876 19.7975 22.1769 19.7319 22.452C19.6663 22.7272 19.4603 22.9473 19.19 23.0308L18.9537 22.2665C19.19 23.0308 19.1897 23.0309 19.1893 23.031L19.1882 23.0314L19.1853 23.0323L19.176 23.0351C19.1726 23.0361 19.1686 23.0373 19.1641 23.0387C19.1584 23.0404 19.1518 23.0423 19.1444 23.0445C19.1176 23.0524 19.0793 23.0635 19.0306 23.077C18.9333 23.1042 18.7937 23.1414 18.619 23.1839C18.27 23.2686 17.7779 23.3747 17.1988 23.4616C16.0542 23.6334 14.5104 23.7396 13.0506 23.4162C11.5746 23.0893 10.1085 22.3007 9.30983 20.6359C8.52839 19.007 8.47073 16.7079 9.38039 13.5429C9.45794 13.2731 9.67125 13.0637 9.94245 12.9911ZM17.3375 21.8179L10.5881 15.2998C10.1155 17.5356 10.2985 18.9977 10.7524 19.9439C11.2727 21.0283 12.229 21.5954 13.3967 21.8541C14.5806 22.1164 15.9019 22.0383 16.9614 21.8793C17.0919 21.8597 17.2176 21.8391 17.3375 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M36.7488 12.9911C37.02 13.0637 37.2333 13.2731 37.3108 13.5429C38.2205 16.7079 38.1628 19.007 37.3814 20.6359C36.5828 22.3007 35.1166 23.0893 33.6406 23.4162C32.1809 23.7396 30.637 23.6334 29.4924 23.4616C28.9134 23.3747 28.4212 23.2686 28.0722 23.1839C27.8975 23.1414 27.758 23.1042 27.6606 23.077C27.6119 23.0635 27.5737 23.0524 27.5468 23.0445C27.5334 23.0406 27.5228 23.0374 27.5152 23.0351L27.5059 23.0323L27.503 23.0314L27.502 23.031C27.5015 23.0309 27.5012 23.0308 27.7375 22.2665L27.5012 23.0308C27.231 22.9473 27.0249 22.7272 26.9593 22.452C26.8937 22.1769 26.9783 21.8876 27.1818 21.6911L35.9862 13.1884C36.1882 12.9934 36.4776 12.9185 36.7488 12.9911ZM29.3537 21.8179C29.4737 21.8391 29.5993 21.8597 29.7299 21.8793C30.7894 22.0383 32.1106 22.1164 33.2946 21.8541C34.4623 21.5954 35.4186 21.0283 35.9388 19.9439C36.3927 18.9977 36.5757 17.5356 36.1031 15.2998L29.3537 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M24.0424 22.3668C24.3034 22.3461 24.5581 22.4545 24.7241 22.6569L26.6479 25.0026L27.9311 24.1085C28.1756 23.9382 28.4945 23.9179 28.7587 24.0558C29.0228 24.1937 29.1885 24.467 29.1885 24.7649V29.2708C29.1885 29.7126 28.8303 30.0708 28.3885 30.0708H19.9094C19.4675 30.0708 19.1094 29.7126 19.1094 29.2708V24.7889C19.1094 24.5095 19.2552 24.2503 19.494 24.1052C19.7327 23.9601 20.0299 23.9501 20.2779 24.0788L22.0934 25.0212L23.4149 22.7605C23.547 22.5345 23.7814 22.3874 24.0424 22.3668ZM24.216 24.5605L23.0908 26.4855C22.8757 26.8535 22.4099 26.9882 22.0316 26.7918L20.7094 26.1055V28.4708H27.5885V26.2973L26.9556 26.7382C26.613 26.9768 26.1445 26.9119 25.8797 26.5891L24.216 24.5605Z" fill="#8A1C13"/> </svg>',
                          width: 48,
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            "60",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: const Color(0xff212121),
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        SvgPicture.string(
                          '<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg"> <path d="M34.1011 45.3926C45.9193 39.8115 50.9756 25.7066 45.3945 13.8883C39.8135 2.0701 25.7085 -2.98614 13.8903 2.59491C2.07205 8.17597 -2.98419 22.2809 2.59687 34.0991C8.17792 45.9174 22.2828 50.9736 34.1011 45.3926Z" fill="#FAC2C2"/> <path d="M24 0.667572C36.8862 0.667572 47.3324 11.1138 47.3324 24C47.3324 36.8862 36.8862 47.3324 24 47.3324C11.1138 47.3324 0.66757 36.8862 0.66757 24C0.66757 11.1138 11.1138 0.667572 24 0.667572ZM24 0C10.7664 0 0 10.7664 0 24C0 37.2336 10.7664 48 24 48C37.2336 48 48 37.2336 48 24C48 10.7664 37.2336 0 24 0Z" fill="#8A1C13"/> <path d="M23.8676 0.667969C14.2262 0.667969 5.95241 6.51641 2.39577 14.8586C1.97317 16.6156 1.74316 18.4478 1.74316 20.3346C1.74316 33.2207 12.1894 43.667 25.0756 43.667C34.717 43.667 42.9912 37.8185 46.5474 29.4763C46.97 27.7193 47.2 25.8872 47.2 24.0008C47.2 11.1142 36.7538 0.667969 23.8676 0.667969Z" fill="#FAFFEA"/> <path d="M10.0435 30.7447C13.1442 30.7447 15.6578 29.3903 15.6578 27.7195C15.6578 26.0488 13.1442 24.6943 10.0435 24.6943C6.94282 24.6943 4.4292 26.0488 4.4292 27.7195C4.4292 29.3903 6.94282 30.7447 10.0435 30.7447Z" fill="#FF8E63"/> <path d="M36.6876 30.7447C39.7883 30.7447 42.3019 29.3903 42.3019 27.7195C42.3019 26.0488 39.7883 24.6943 36.6876 24.6943C33.5869 24.6943 31.0732 26.0488 31.0732 27.7195C31.0732 29.3903 33.5869 30.7447 36.6876 30.7447Z" fill="#FF8E63"/> <path d="M13.6627 25.5145C13.0546 26.3945 12.4465 27.2748 11.8384 28.1548C11.6671 28.4028 11.7845 28.803 12.0444 28.9402C12.3369 29.0947 12.6473 28.9985 12.8298 28.7341C13.4379 27.8541 14.046 26.9741 14.6541 26.0938C14.8254 25.8458 14.708 25.4457 14.448 25.3084C14.1556 25.1539 13.8456 25.2501 13.6627 25.5145Z" fill="#8A1C13"/> <path d="M10.5017 25.1997C9.93583 26.0572 9.36998 26.9148 8.80451 27.7727C8.63883 28.024 8.74654 28.4186 9.01058 28.5581C9.29817 28.7099 9.61906 28.6202 9.79595 28.352C10.3618 27.4944 10.9276 26.6369 11.4935 25.779C11.6592 25.5276 11.5515 25.1331 11.2874 24.9936C10.9995 24.8417 10.6786 24.9315 10.5017 25.1997Z" fill="#8A1C13"/> <path d="M8.5493 24.6615C8.09902 25.2124 7.64836 25.7629 7.19808 26.3138C7.09897 26.4353 7.02979 26.5572 7.02979 26.7199C7.02979 26.8606 7.09224 27.0289 7.19808 27.1261C7.30766 27.2267 7.45127 27.3011 7.60386 27.2944C7.74709 27.288 7.91502 27.242 8.01001 27.1261C8.46029 26.5752 8.91095 26.0247 9.36123 25.4738C9.46034 25.3526 9.52953 25.2303 9.52953 25.0677C9.52953 24.927 9.46707 24.7587 9.36123 24.6619C9.25165 24.5613 9.10804 24.4869 8.95508 24.4936C8.81184 24.4999 8.64392 24.5459 8.5493 24.6615Z" fill="#8A1C13"/> <path d="M32.0368 26.0951C32.6449 26.9751 33.253 27.8555 33.8611 28.7355C34.0312 28.9819 34.3723 29.1181 34.6465 28.9415C34.8918 28.7833 35.035 28.4202 34.8525 28.1562C34.2444 27.2762 33.6363 26.3958 33.0282 25.5158C32.8577 25.2693 32.517 25.1328 32.2428 25.3097C31.9975 25.4676 31.8539 25.8307 32.0368 26.0951Z" fill="#8A1C13"/> <path d="M35.1971 25.7793C35.763 26.6368 36.3288 27.4944 36.8943 28.3523C37.0596 28.6025 37.4093 28.7327 37.6797 28.5584C37.9295 28.3972 38.0627 28.0412 37.8858 27.773C37.3199 26.9155 36.7541 26.0575 36.1882 25.2C36.0233 24.9498 35.6732 24.8196 35.4028 24.9939C35.1534 25.1547 35.0202 25.5111 35.1971 25.7793Z" fill="#8A1C13"/> <path d="M37.3295 25.4738C37.7798 26.0247 38.2304 26.5752 38.6807 27.126C38.7682 27.2334 38.9541 27.2943 39.0865 27.2943C39.2275 27.2943 39.3954 27.2319 39.4926 27.126C39.5932 27.0165 39.6677 26.8729 39.6609 26.7199C39.6538 26.5595 39.5944 26.4379 39.4926 26.3137C39.0423 25.7629 38.5917 25.2123 38.1414 24.6615C38.0539 24.5541 37.868 24.4932 37.7356 24.4932C37.5946 24.4932 37.4267 24.5556 37.3299 24.6615C37.2293 24.771 37.1548 24.9147 37.1616 25.0672C37.1683 25.2284 37.2281 25.35 37.3295 25.4738Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M9.94245 12.9911C10.2137 12.9185 10.5031 12.9934 10.705 13.1884L19.5095 21.6911C19.7129 21.8876 19.7975 22.1769 19.7319 22.452C19.6663 22.7272 19.4603 22.9473 19.19 23.0308L18.9537 22.2665C19.19 23.0308 19.1897 23.0309 19.1893 23.031L19.1882 23.0314L19.1853 23.0323L19.176 23.0351C19.1726 23.0361 19.1686 23.0373 19.1641 23.0387C19.1584 23.0404 19.1518 23.0423 19.1444 23.0445C19.1176 23.0524 19.0793 23.0635 19.0306 23.077C18.9333 23.1042 18.7937 23.1414 18.619 23.1839C18.27 23.2686 17.7779 23.3747 17.1988 23.4616C16.0542 23.6334 14.5104 23.7396 13.0506 23.4162C11.5746 23.0893 10.1085 22.3007 9.30983 20.6359C8.52839 19.007 8.47073 16.7079 9.38039 13.5429C9.45794 13.2731 9.67125 13.0637 9.94245 12.9911ZM17.3375 21.8179L10.5881 15.2998C10.1155 17.5356 10.2985 18.9977 10.7524 19.9439C11.2727 21.0283 12.229 21.5954 13.3967 21.8541C14.5806 22.1164 15.9019 22.0383 16.9614 21.8793C17.0919 21.8597 17.2176 21.8391 17.3375 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M36.7488 12.9911C37.02 13.0637 37.2333 13.2731 37.3108 13.5429C38.2205 16.7079 38.1628 19.007 37.3814 20.6359C36.5828 22.3007 35.1166 23.0893 33.6406 23.4162C32.1809 23.7396 30.637 23.6334 29.4924 23.4616C28.9134 23.3747 28.4212 23.2686 28.0722 23.1839C27.8975 23.1414 27.758 23.1042 27.6606 23.077C27.6119 23.0635 27.5737 23.0524 27.5468 23.0445C27.5334 23.0406 27.5228 23.0374 27.5152 23.0351L27.5059 23.0323L27.503 23.0314L27.502 23.031C27.5015 23.0309 27.5012 23.0308 27.7375 22.2665L27.5012 23.0308C27.231 22.9473 27.0249 22.7272 26.9593 22.452C26.8937 22.1769 26.9783 21.8876 27.1818 21.6911L35.9862 13.1884C36.1882 12.9934 36.4776 12.9185 36.7488 12.9911ZM29.3537 21.8179C29.4737 21.8391 29.5993 21.8597 29.7299 21.8793C30.7894 22.0383 32.1106 22.1164 33.2946 21.8541C34.4623 21.5954 35.4186 21.0283 35.9388 19.9439C36.3927 18.9977 36.5757 17.5356 36.1031 15.2998L29.3537 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M24.0424 22.3668C24.3034 22.3461 24.5581 22.4545 24.7241 22.6569L26.6479 25.0026L27.9311 24.1085C28.1756 23.9382 28.4945 23.9179 28.7587 24.0558C29.0228 24.1937 29.1885 24.467 29.1885 24.7649V29.2708C29.1885 29.7126 28.8303 30.0708 28.3885 30.0708H19.9094C19.4675 30.0708 19.1094 29.7126 19.1094 29.2708V24.7889C19.1094 24.5095 19.2552 24.2503 19.494 24.1052C19.7327 23.9601 20.0299 23.9501 20.2779 24.0788L22.0934 25.0212L23.4149 22.7605C23.547 22.5345 23.7814 22.3874 24.0424 22.3668ZM24.216 24.5605L23.0908 26.4855C22.8757 26.8535 22.4099 26.9882 22.0316 26.7918L20.7094 26.1055V28.4708H27.5885V26.2973L26.9556 26.7382C26.613 26.9768 26.1445 26.9119 25.8797 26.5891L24.216 24.5605Z" fill="#8A1C13"/> </svg>',
                          width: 48,
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            "60",
                            style: GoogleFonts.urbanist(
                                fontSize: 14.sp,
                                color: const Color(0xff212121),
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        SvgPicture.string(
                          '<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg"> <path d="M34.1011 45.3926C45.9193 39.8115 50.9756 25.7066 45.3945 13.8883C39.8135 2.0701 25.7085 -2.98614 13.8903 2.59491C2.07205 8.17597 -2.98419 22.2809 2.59687 34.0991C8.17792 45.9174 22.2828 50.9736 34.1011 45.3926Z" fill="#FAC2C2"/> <path d="M24 0.667572C36.8862 0.667572 47.3324 11.1138 47.3324 24C47.3324 36.8862 36.8862 47.3324 24 47.3324C11.1138 47.3324 0.66757 36.8862 0.66757 24C0.66757 11.1138 11.1138 0.667572 24 0.667572ZM24 0C10.7664 0 0 10.7664 0 24C0 37.2336 10.7664 48 24 48C37.2336 48 48 37.2336 48 24C48 10.7664 37.2336 0 24 0Z" fill="#8A1C13"/> <path d="M23.8676 0.667969C14.2262 0.667969 5.95241 6.51641 2.39577 14.8586C1.97317 16.6156 1.74316 18.4478 1.74316 20.3346C1.74316 33.2207 12.1894 43.667 25.0756 43.667C34.717 43.667 42.9912 37.8185 46.5474 29.4763C46.97 27.7193 47.2 25.8872 47.2 24.0008C47.2 11.1142 36.7538 0.667969 23.8676 0.667969Z" fill="#FAFFEA"/> <path d="M10.0435 30.7447C13.1442 30.7447 15.6578 29.3903 15.6578 27.7195C15.6578 26.0488 13.1442 24.6943 10.0435 24.6943C6.94282 24.6943 4.4292 26.0488 4.4292 27.7195C4.4292 29.3903 6.94282 30.7447 10.0435 30.7447Z" fill="#FF8E63"/> <path d="M36.6876 30.7447C39.7883 30.7447 42.3019 29.3903 42.3019 27.7195C42.3019 26.0488 39.7883 24.6943 36.6876 24.6943C33.5869 24.6943 31.0732 26.0488 31.0732 27.7195C31.0732 29.3903 33.5869 30.7447 36.6876 30.7447Z" fill="#FF8E63"/> <path d="M13.6627 25.5145C13.0546 26.3945 12.4465 27.2748 11.8384 28.1548C11.6671 28.4028 11.7845 28.803 12.0444 28.9402C12.3369 29.0947 12.6473 28.9985 12.8298 28.7341C13.4379 27.8541 14.046 26.9741 14.6541 26.0938C14.8254 25.8458 14.708 25.4457 14.448 25.3084C14.1556 25.1539 13.8456 25.2501 13.6627 25.5145Z" fill="#8A1C13"/> <path d="M10.5017 25.1997C9.93583 26.0572 9.36998 26.9148 8.80451 27.7727C8.63883 28.024 8.74654 28.4186 9.01058 28.5581C9.29817 28.7099 9.61906 28.6202 9.79595 28.352C10.3618 27.4944 10.9276 26.6369 11.4935 25.779C11.6592 25.5276 11.5515 25.1331 11.2874 24.9936C10.9995 24.8417 10.6786 24.9315 10.5017 25.1997Z" fill="#8A1C13"/> <path d="M8.5493 24.6615C8.09902 25.2124 7.64836 25.7629 7.19808 26.3138C7.09897 26.4353 7.02979 26.5572 7.02979 26.7199C7.02979 26.8606 7.09224 27.0289 7.19808 27.1261C7.30766 27.2267 7.45127 27.3011 7.60386 27.2944C7.74709 27.288 7.91502 27.242 8.01001 27.1261C8.46029 26.5752 8.91095 26.0247 9.36123 25.4738C9.46034 25.3526 9.52953 25.2303 9.52953 25.0677C9.52953 24.927 9.46707 24.7587 9.36123 24.6619C9.25165 24.5613 9.10804 24.4869 8.95508 24.4936C8.81184 24.4999 8.64392 24.5459 8.5493 24.6615Z" fill="#8A1C13"/> <path d="M32.0368 26.0951C32.6449 26.9751 33.253 27.8555 33.8611 28.7355C34.0312 28.9819 34.3723 29.1181 34.6465 28.9415C34.8918 28.7833 35.035 28.4202 34.8525 28.1562C34.2444 27.2762 33.6363 26.3958 33.0282 25.5158C32.8577 25.2693 32.517 25.1328 32.2428 25.3097C31.9975 25.4676 31.8539 25.8307 32.0368 26.0951Z" fill="#8A1C13"/> <path d="M35.1971 25.7793C35.763 26.6368 36.3288 27.4944 36.8943 28.3523C37.0596 28.6025 37.4093 28.7327 37.6797 28.5584C37.9295 28.3972 38.0627 28.0412 37.8858 27.773C37.3199 26.9155 36.7541 26.0575 36.1882 25.2C36.0233 24.9498 35.6732 24.8196 35.4028 24.9939C35.1534 25.1547 35.0202 25.5111 35.1971 25.7793Z" fill="#8A1C13"/> <path d="M37.3295 25.4738C37.7798 26.0247 38.2304 26.5752 38.6807 27.126C38.7682 27.2334 38.9541 27.2943 39.0865 27.2943C39.2275 27.2943 39.3954 27.2319 39.4926 27.126C39.5932 27.0165 39.6677 26.8729 39.6609 26.7199C39.6538 26.5595 39.5944 26.4379 39.4926 26.3137C39.0423 25.7629 38.5917 25.2123 38.1414 24.6615C38.0539 24.5541 37.868 24.4932 37.7356 24.4932C37.5946 24.4932 37.4267 24.5556 37.3299 24.6615C37.2293 24.771 37.1548 24.9147 37.1616 25.0672C37.1683 25.2284 37.2281 25.35 37.3295 25.4738Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M9.94245 12.9911C10.2137 12.9185 10.5031 12.9934 10.705 13.1884L19.5095 21.6911C19.7129 21.8876 19.7975 22.1769 19.7319 22.452C19.6663 22.7272 19.4603 22.9473 19.19 23.0308L18.9537 22.2665C19.19 23.0308 19.1897 23.0309 19.1893 23.031L19.1882 23.0314L19.1853 23.0323L19.176 23.0351C19.1726 23.0361 19.1686 23.0373 19.1641 23.0387C19.1584 23.0404 19.1518 23.0423 19.1444 23.0445C19.1176 23.0524 19.0793 23.0635 19.0306 23.077C18.9333 23.1042 18.7937 23.1414 18.619 23.1839C18.27 23.2686 17.7779 23.3747 17.1988 23.4616C16.0542 23.6334 14.5104 23.7396 13.0506 23.4162C11.5746 23.0893 10.1085 22.3007 9.30983 20.6359C8.52839 19.007 8.47073 16.7079 9.38039 13.5429C9.45794 13.2731 9.67125 13.0637 9.94245 12.9911ZM17.3375 21.8179L10.5881 15.2998C10.1155 17.5356 10.2985 18.9977 10.7524 19.9439C11.2727 21.0283 12.229 21.5954 13.3967 21.8541C14.5806 22.1164 15.9019 22.0383 16.9614 21.8793C17.0919 21.8597 17.2176 21.8391 17.3375 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M36.7488 12.9911C37.02 13.0637 37.2333 13.2731 37.3108 13.5429C38.2205 16.7079 38.1628 19.007 37.3814 20.6359C36.5828 22.3007 35.1166 23.0893 33.6406 23.4162C32.1809 23.7396 30.637 23.6334 29.4924 23.4616C28.9134 23.3747 28.4212 23.2686 28.0722 23.1839C27.8975 23.1414 27.758 23.1042 27.6606 23.077C27.6119 23.0635 27.5737 23.0524 27.5468 23.0445C27.5334 23.0406 27.5228 23.0374 27.5152 23.0351L27.5059 23.0323L27.503 23.0314L27.502 23.031C27.5015 23.0309 27.5012 23.0308 27.7375 22.2665L27.5012 23.0308C27.231 22.9473 27.0249 22.7272 26.9593 22.452C26.8937 22.1769 26.9783 21.8876 27.1818 21.6911L35.9862 13.1884C36.1882 12.9934 36.4776 12.9185 36.7488 12.9911ZM29.3537 21.8179C29.4737 21.8391 29.5993 21.8597 29.7299 21.8793C30.7894 22.0383 32.1106 22.1164 33.2946 21.8541C34.4623 21.5954 35.4186 21.0283 35.9388 19.9439C36.3927 18.9977 36.5757 17.5356 36.1031 15.2998L29.3537 21.8179Z" fill="#8A1C13"/> <path fill-rule="evenodd" clip-rule="evenodd" d="M24.0424 22.3668C24.3034 22.3461 24.5581 22.4545 24.7241 22.6569L26.6479 25.0026L27.9311 24.1085C28.1756 23.9382 28.4945 23.9179 28.7587 24.0558C29.0228 24.1937 29.1885 24.467 29.1885 24.7649V29.2708C29.1885 29.7126 28.8303 30.0708 28.3885 30.0708H19.9094C19.4675 30.0708 19.1094 29.7126 19.1094 29.2708V24.7889C19.1094 24.5095 19.2552 24.2503 19.494 24.1052C19.7327 23.9601 20.0299 23.9501 20.2779 24.0788L22.0934 25.0212L23.4149 22.7605C23.547 22.5345 23.7814 22.3874 24.0424 22.3668ZM24.216 24.5605L23.0908 26.4855C22.8757 26.8535 22.4099 26.9882 22.0316 26.7918L20.7094 26.1055V28.4708H27.5885V26.2973L26.9556 26.7382C26.613 26.9768 26.1445 26.9119 25.8797 26.5891L24.216 24.5605Z" fill="#8A1C13"/> </svg>',
                          width: 48,
                        ),
                      ],
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Text(
                    "Tap mood to see more details",
                    style: GoogleFonts.urbanist(
                        fontSize: 12.sp,
                        color: const Color(0xff616161),
                        fontWeight: FontWeight.w500),
                  ),
                )
              ],
            ),
          ),
        ]));
  }

  Widget buildCalendar(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    DateTime firstDayOfMonth = DateTime(month.year, month.month, 1);
    int weekdayOfFirstDay = firstDayOfMonth.weekday;

    DateTime lastDayOfPreviousMonth =
        firstDayOfMonth.subtract(const Duration(days: 1));
    int daysInPreviousMonth = lastDayOfPreviousMonth.day;
    DateTime lastDayOfMonth = DateTime(month.year, month.month + 1, 1)
        .subtract(const Duration(days: 1));
    int weekdayOfLastDay = lastDayOfMonth.weekday;

    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 0.5,
      ),
      itemCount: daysInMonth + weekdayOfFirstDay - 1 + 7 - weekdayOfLastDay,
      itemBuilder: (context, index) {
        if (index < weekdayOfFirstDay - 1) {
          int previousMonthDay =
              daysInPreviousMonth - (weekdayOfFirstDay - index) + 2;
          return Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 4),
                child: SvgPicture.asset("assets/icons/mood_placeholder.svg"),
              ),
              Text(
                "$previousMonthDay",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                    color: const Color(0xffBDBDBD),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500),
              )
            ],
          );
        } else {
          DateTime date =
              DateTime(month.year, month.month, index - weekdayOfFirstDay + 2);
          String text = date.day.toString();

          return InkWell(
            onTap: () {},
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 4),
                  child: SvgPicture.asset("assets/icons/mood_placeholder.svg"),
                ),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      color: index > date.day + weekdayOfFirstDay - 2
                          ? const Color(0xffBDBDBD)
                          : const Color(0xff212121),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500),
                )
              ],
            ),
          );
        }
      },
    );
  }

  Widget buildYearCalendar(year) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: 5, bottom: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 13,
        childAspectRatio: 0.6,
      ),
      itemCount: 13 * 31,
      itemBuilder: (context, index) {
        if (index % 13 == 0) {
          return Container(
            width: 16,
            height: 20,
            alignment: Alignment.center,
            margin: const EdgeInsets.only(bottom: 8),
            child: Text("${(index ~/ 13) + 1}",
                style: GoogleFonts.urbanist(
                    fontSize: 12.sp,
                    color: const Color(0xff616161),
                    fontWeight: FontWeight.w500)),
          );
        }

        return Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.only(bottom: 8),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.green),
          ),
        );
      },
    );
  }
}
