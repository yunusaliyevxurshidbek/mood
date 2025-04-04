import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_event.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_state.dart';
import '../../../data/helpers/firestore_services.dart';

class RecordType extends StatelessWidget {
  const RecordType({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreServices _firestoreServices = FirestoreServices();

    return BlocBuilder<SetupBloc, SetupState>(
      builder: (context, state) {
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
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5, bottom: 20),
                    child: Text(
                      "Track activities that matter to you. Choose the types of activities you want to log.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (snapshot.hasData)
                    Column(
                      children: snapshot.data!.map<Widget>((activity) {
                        final isSelected = activity.id == state.recordTypeId;

                        return GestureDetector(
                          onTap: () {
                            context.read<SetupBloc>().add(UpdateRecordType(activity.id));
                          },
                          child: Container(
                            width: 1.sw - 48,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 20,
                            ),
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                width: 1,
                                color: isSelected
                                    ? context.colors.primary
                                    : context.colors.dividerLight,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      activity.name,
                                      style: GoogleFonts.urbanist(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                        height: 1.4,
                                      ),
                                    ),
                                    StreamBuilder(
                                      stream: _firestoreServices.getActivtyItems(activity.id),
                                      builder: (context, snapshot) {
                                        if (snapshot.hasData) {
                                          return Padding(
                                            padding: const EdgeInsets.only(top: 8),
                                            child: Text(
                                              snapshot.data!
                                                  .map((data) => data.name)
                                                  .join(", "),
                                              style: GoogleFonts.urbanist(
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w500,
                                                height: 1.6,
                                              ),
                                            ),
                                          );
                                        }
                                        return const SizedBox();
                                      },
                                    ),
                                  ],
                                ),
                                if (isSelected)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Icon(
                                      Icons.check,
                                      size: 32.sp,
                                      color: context.colors.primary,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
