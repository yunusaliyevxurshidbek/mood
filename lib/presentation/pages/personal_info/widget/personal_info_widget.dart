import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../../data/models/user__personal_info_model.dart';
import '../../../blocs/personal_info/personal_info_cubit.dart';
import '../../../blocs/personal_info/personal_info_state.dart';
import 'birth_date_picker.dart';
import 'gender_picker_bottomsheet.dart';

class PersonalInfoWidget extends StatefulWidget {
  const PersonalInfoWidget({super.key});

  @override
  State<PersonalInfoWidget> createState() => _PersonalInfoWidgetState();
}

class _PersonalInfoWidgetState extends State<PersonalInfoWidget> {
  File? _selectedImage;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<String?> _uploadImage(File imageFile) async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final storageRef =
          FirebaseStorage.instance.ref().child('profile_photos/$uid.jpg');

      await storageRef.putFile(imageFile);
      final downloadUrl = await storageRef.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      debugPrint("Image upload error: $e");
      return null;
    }
  }

  bool isEditMode = false;
  bool isLoading = false;
  String selectedGender = '';
  String selectedBirthDate = '';

  bool isCameraPressed = false;
  bool isGalleryPressed = false;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PersonalInfoCubit>().state;

    if (state is UserLoaded) {
      if (!isEditMode) {
        nameController.text = state.user.name;
        emailController.text = state.user.email;
        phoneController.text = state.user.phoneNumber;

        selectedGender = state.user.gender;
        selectedBirthDate = state.user.birthDate;
      }
      return _buildUserUI(state);
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildUserUI(UserLoaded state) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Avatar
        Stack(
          children: [
            ClipOval(
              child: _selectedImage != null
                  ? Image.file(
                      _selectedImage!,
                      height: 80.h,
                      width: 70.w,
                      fit: BoxFit.cover,
                    )
                  : state.user.profilePhoto != null &&
                          state.user.profilePhoto!.isNotEmpty
                      ? Image.network(
                          state.user.profilePhoto!,
                          height: 80.h,
                          width: 80.w,
                          fit: BoxFit.cover,
                        )
                      : SvgPicture.asset(
                          "assets/icons/user.svg",
                          height: 80.h,
                          width: 80.w,
                        ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isEditMode = !isEditMode;
                  });
                },
                child: SvgPicture.asset("assets/icons/pencil.svg"),
              ),
            ),
          ],
        ),

        // profile_photo:
        if (isEditMode)
          Row(
            spacing: 15,
            children: [
              // camera:
              Expanded(
                child: GestureDetector(
                  onTapDown: (_) => setState(() => isCameraPressed = true),
                  onTapUp: (_) => setState(() => isCameraPressed = false),
                  onTapCancel: () => setState(() => isCameraPressed = false),
                  onTap: () {
                    _pickImage(ImageSource.camera);
                  },
                  child: Opacity(
                    opacity: isCameraPressed ? 0.7 : 1.0,
                    child: Container(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 30, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: context.colors.onPrimary,
                        border:
                            Border.all(width: 1, color: context.colors.primary),
                      ),
                      child: SvgPicture.asset("assets/icons/camera.svg"),
                    ),
                  ),
                ),
              ),

              // gallery:
              Expanded(
                child: GestureDetector(
                  onTapDown: (_) => setState(() => isGalleryPressed = true),
                  onTapUp: (_) => setState(() => isGalleryPressed = false),
                  onTapCancel: () => setState(() => isGalleryPressed = false),
                  onTap: () {
                    _pickImage(ImageSource.gallery);
                  },
                  child: Opacity(
                    opacity: isGalleryPressed ? 0.7 : 1.0,
                    child: Container(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 30, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: context.colors.onPrimary,
                        border:
                            Border.all(width: 1, color: context.colors.primary),
                      ),
                      child: SvgPicture.asset("assets/icons/gallery.svg"),
                    ),
                  ),
                ),
              ),
            ],
          ),

        _buildInfoField(
          label: "Full Name",
          value: nameController.text,
          isEditable: isEditMode,
          controller: nameController,
        ),

        // Email
        _buildInfoField(
          label: "Email",
          value: emailController.text,
          icon: "assets/icons/email.svg",
          isEditable: isEditMode,
          controller: emailController,
        ),

        // Phone number
        _buildInfoField(
          label: "Phone Number",
          value: phoneController.text,
          isEditable: isEditMode,
          controller: phoneController,
        ),

        // Gender
        _buildInfoField(
          label: "Gender",
          value: state.user.gender,
          suffixIcon: GestureDetector(
            onTap: () async {
              final gender = await showModalBottomSheet<String>(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (BuildContext context) =>
                    const GenderPickerBottomsheet(),
              );

              if (gender != null) {
                setState(() {
                  selectedGender = gender;
                });
              }
            },
            child: SvgPicture.asset("assets/icons/arrow_down.svg"),
          ),
        ),

        // Date of Birth
        _buildInfoField(
          label: "Date of Birth",
          value: selectedBirthDate?.isNotEmpty == true
              ? selectedBirthDate!
              : "Select birth date",
          suffixIcon: GestureDetector(
            onTap: () async {
              final pickedDate = await showBirthDatePicker(context);
              if (pickedDate != null) {
                setState(() {
                  selectedBirthDate = pickedDate;
                });
              }
            },
            child: SvgPicture.asset(
              "assets/icons/calendar.svg",
              color: context.colors.scrim,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Save Button
        if (isEditMode && !isLoading)
          GestureDetector(
            onTap: _saveUserInfo,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.primary,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                "Save",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w600,
                  color: context.colors.onPrimary,
                  fontSize: 18.sp,
                ),
              ),
            ),
          ),
        if (isLoading) const CircularProgressIndicator(),
      ],
    );
  }

  Future<void> _saveUserInfo() async {
    setState(() {
      isLoading = true;
    });

    try {
      String? imageUrl; // TODO:
      if (_selectedImage != null) {
        imageUrl = await _uploadImage(_selectedImage!);
      }

      final updatedUser = PersonalInfoModel(
        name: nameController.text,
        email: emailController.text,
        gender: selectedGender,
        birthDate: selectedBirthDate,
        phoneNumber: phoneController.text,
      );

      final uid = FirebaseAuth.instance.currentUser!.uid;
      final updateData = {
        'name': updatedUser.name,
        'email': updatedUser.email,
        'gender': updatedUser.gender,
        'phoneNumber': updatedUser.phoneNumber,
        'birthDate': updatedUser.birthDate,
      };

      if (imageUrl != null) {
        updateData['profilePhoto'] = imageUrl;
      }

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .update(updateData);

      context.read<PersonalInfoCubit>().fetchUserData();

      setState(() {
        isEditMode = false;
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User info updated successfully!')),
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Widget _buildInfoField({
    required String label,
    required String value,
    String? icon,
    Widget? suffixIcon,
    bool isEditable = false,
    TextEditingController? controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w600,
            color: const Color(0xFF212121),
            fontSize: 20.sp,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFFAFAFA)),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                SvgPicture.asset(icon, width: 18, height: 18),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: isEditable && controller != null
                    ? TextField(
                        controller: controller,
                        decoration:
                            const InputDecoration.collapsed(hintText: ""),
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF212121),
                          fontSize: 18.sp,
                        ),
                      )
                    : Text(
                        value,
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF212121),
                          fontSize: 18.sp,
                        ),
                      ),
              ),
              if (suffixIcon != null) suffixIcon,
            ],
          ),
        ),
      ],
    );
  }
}
