import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../../data/repositories/device_repository.dart';
import '../../../blocs/device_management/device_bloc.dart';

class DeviceManagementPage extends StatelessWidget {
  const DeviceManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DeviceBloc(DeviceRepository(
        firestore: FirebaseFirestore.instance,
        auth: FirebaseAuth.instance,
      ))
        ..add(LoadDevicesEvent()),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "Device Management",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.scrim,
              fontSize: 25.sp,
            ),
          ),
        ),
        body: BlocBuilder<DeviceBloc, DeviceState>(
          builder: (context, state) {
            if (state is DeviceLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DeviceLoaded) {
              return Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 16, vertical: 10),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Active Sessions: ${state.devices.length}",
                      style: GoogleFonts.urbanist(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: context.colors.scrim,
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: context.colors.dividerLight,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.devices.length,
                        itemBuilder: (context, index) {
                          final device = state.devices[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: context.colors.onSecondary,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: ListTile(
                              leading: Icon(
                                device.platform == 'iOS'
                                    ? Icons.phone_iphone
                                    : Icons.android,
                                size: 32,
                                color: context.colors.primary,
                              ),
                              title: Text(device.deviceModel,
                                  style: GoogleFonts.urbanist(
                                    fontSize: 21.sp,
                                    color: context.colors.scrim,
                                    fontWeight: FontWeight.w700,
                                  )),
                              subtitle: Text(
                                "Platform: ${device.platform}\nLogin: ${_formatDate(device.loginTime)}",
                                style: GoogleFonts.urbanist(
                                  color: context.colors.greyScale700,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is DeviceError) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }

  String _formatDate(String isoDate) {
    try {
      final dateTime = DateTime.parse(isoDate);
      return "${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}";
    } catch (e) {
      return isoDate;
    }
  }
}
