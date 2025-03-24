import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';


class PersonalInfoWidget extends StatelessWidget {
  const PersonalInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 20,
              children: [
                // avatar:
                Stack(
                  children: [
                    ClipOval(
                      child: SvgPicture.asset(
                        "assets/icons/user.svg",
                        height: 80.h,
                        width: 80.w,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: SvgPicture.asset(
                          "assets/icons/pencil.svg"
                      ),
                    ),
                  ],
                ),

                // name:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Full Name",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                      fontSize: 20.sp,
                    ),),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 18),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1,color: Color(0xFFFAFAFA),),
                      ),
                      child: Text( "Andrew Ainsley",style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF212121),
                        fontSize: 20.sp,
                      ),),

                    ),
                  ],
                ),

                // email:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Email",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF212121),
                      fontSize: 20.sp,
                    ),),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 18),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color:  const Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1,color:  const Color(0xFFFAFAFA),),
                      ),
                      child: Row(
                        spacing: 5,
                        children: [
                          SvgPicture.asset(
                            "assets/icons/email.svg",
                            width: 17.92,
                            height: 16.25,
                          ),
                          Text("andrewainsley@gmail.com",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF212121),
                            fontSize: 18.sp,
                          ),),
                        ],
                      ),

                    ),
                  ],
                ),

                // number:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Phone number",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF212121),
                      fontSize: 20.sp,
                    ),),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 18),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color:  const Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1,color: const Color(0xFFFAFAFA),),
                      ),
                      child: Row(
                        spacing: 5,
                        children: [
                          SvgPicture.asset(
                            "assets/icons/usa_flag.svg",
                            width: 17.92,
                            height: 16.25,
                          ),
                          const SizedBox(width: 5,),
                          SvgPicture.asset(
                            "assets/icons/arrow_down.svg",
                            width: 10,
                            height: 10,
                          ),
                          const SizedBox(width: 5,),
                          Text("+1 (646) 555-4099",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF212121),
                            fontSize: 18.sp,
                          ),),
                        ],
                      ),

                    ),
                  ],
                ),

                // gender:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Gender",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                      fontSize: 20.sp,
                    ),),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 18),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1,color: Color(0xFFFAFAFA),),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Male",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF212121),
                            fontSize: 20.sp,
                          ),),
                          InkWell(
                            onTap: (){},
                            child: SvgPicture.asset(
                              "assets/icons/arrow_down.svg"
                            ),
                          ),
                        ],
                      ),

                    ),
                  ],
                ),

                // birthday:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Date of Birth",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                      fontSize: 20.sp,
                    ),),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 18),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1,color: Color(0xFFFAFAFA),),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("25-12-1995",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF212121),
                            fontSize: 20.sp,
                          ),),
                          InkWell(
                            onTap: (){
                              // TODO:
                            },
                            child: SvgPicture.asset(
                              "assets/icons/calendar.svg",
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                    ),
                  ],
                ),
              ],
            );
          }
        }
