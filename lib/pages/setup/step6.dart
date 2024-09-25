import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';
import 'package:mood_tracker/helpers/firestore_services.dart';

class Step6 extends StatefulWidget {
  const Step6({super.key});

  @override
  State<Step6> createState() => Step6State();
}

class Step6State extends State<Step6> {
  final FirestoreServices _firestoreServices = FirestoreServices();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: _firestoreServices.getActivities(),
        builder: (context, snapshot) {
          return Container(
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  "What do you want to record?",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      fontSize: 24.sp, fontWeight: FontWeight.w700),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 20),
                  child: Text(
                    "Track activities that matter to you. Choose the types of activities you want to log.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.urbanist(
                        fontSize: 14.sp, fontWeight: FontWeight.w500),
                  ),
                ),
                if (snapshot.hasData)
                  Column(
                    children: snapshot.data!.map((activity) {
                      return Container(
                          width: 1.sw - 48,
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 20),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  width: 2.5, color: LightMode.main)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    activity.name,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.urbanist(
                                        fontSize: 16.sp,
                                        height: 1.4,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  StreamBuilder(
                                      stream: _firestoreServices
                                          .getActivtyItems(activity.id),
                                      builder: (context, snapshot) {
                                        if (snapshot.hasData) {
                                          return Container(
                                            padding:
                                                const EdgeInsets.only(top: 8),
                                            child: Text(
                                              snapshot.data!
                                                  .map((data) => data.name)
                                                  .join(", "),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.urbanist(
                                                  fontSize: 13.sp,
                                                  height: 1.6,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          );
                                        }
                                        return const SizedBox();
                                      })
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Icon(
                                  Icons.check,
                                  size: 32.sp,
                                  color: LightMode.main,
                                ),
                              )
                            ],
                          ));
                    }).toList(),
                  )
              ],
            ),
          );
        });
  }
}
