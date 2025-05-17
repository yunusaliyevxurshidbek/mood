import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_state.dart';
import 'package:mood_tracker/presentation/pages/setup/components/shimmer_loading.dart';
import '../../blocs/setup/setup_event.dart';
import 'components/record_type_widget.dart';

extension StringCasingExtension on String {
  String capitalize() {
    if (isEmpty) return '';
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }
}

class RecordType extends StatefulWidget {
  const RecordType({super.key});

  @override
  State<RecordType> createState() => _RecordTypeState();
}

class _RecordTypeState extends State<RecordType> {
  late Future<Map<String, List<String>>> _emojiFuture;

  @override
  void initState() {
    super.initState();
    _emojiFuture = fetchEmojis();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetupBloc, SetupState>(
      builder: (context, state) {
        return FutureBuilder<Map<String, List<String>>>(
          future: _emojiFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLoadingUI();
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: GoogleFonts.urbanist(fontSize: 16.sp),
                ),
              );
            }

            final data = snapshot.data!;
            return _buildMainUI(context, data, state);
          },
        );
      },
    );
  }

  Widget _buildMainUI(
      BuildContext context, Map<String, List<String>> data, SetupState state) {
    return Container(
      height: 1.sh,
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Text(
            "What do you want to record?",
            style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            "Track activities that matter to you...",
            style: GoogleFonts.urbanist(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 20.h),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final entry = data.entries.elementAt(index);
                final isSelected = state.recordTypeIds.contains(entry.key);

                return GestureDetector(
                  onTap: () {
                    context.read<SetupBloc>().add(UpdateRecordType(entry.key));
                  },
                  child: Container(
                    padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20, vertical: 16),
                    margin: EdgeInsets.symmetric(vertical: 8.h),
                    decoration: BoxDecoration(
                      color: context.colors.onPrimary,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        width: 1,
                        color: isSelected
                            ? context.colors.primary
                            : context.colors.dividerLight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.key.capitalize(),
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.sp,
                                  color: context.colors.scrim,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                entry.value.join(', '),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                  color: context.colors.greyScale,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          SvgPicture.asset(
                            "assets/icons/confirm.svg",
                            color: context.colors.primary,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingUI() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "What do you want to record?",
            style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            "Track activities that matter to you...",
            style: GoogleFonts.urbanist(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 20.h),
          shimmerLoading(),
        ],
      ),
    );
  }
}
