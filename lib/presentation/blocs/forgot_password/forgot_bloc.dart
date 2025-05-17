import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_event.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_state.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  ForgotPasswordBloc() : super(ForgotPasswordInitial()) {
    on<SendOtpEvent>(_sendOtp);
    on<VerifyOtpEvent>(_verifyOtp);
    on<ResetPasswordEvent>(_resetPassword);
  }

  Future<void> _sendOtp(
      SendOtpEvent event, Emitter<ForgotPasswordState> emit) async {
    emit(ForgotPasswordLoading());
    try {
      if (!event.email.contains('@')) {
        emit(ForgotPasswordError("Noto‘g‘ri email formati"));
        return;
      }

      // Email borligini tekshiramiz
      final userQuery = await _firestore
          .collection('users')
          .where('email', isEqualTo: event.email)
          .get();

      if (userQuery.docs.isEmpty) {
        emit(ForgotPasswordError("Bunday email ro'yxatdan o'tmagan"));
        return;
      }

      final userId = userQuery.docs.first.id;

      // OTP yaratamiz
      final otp = (Random().nextInt(9000) + 1000).toString();

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('otp_codes')
          .doc('code')
          .set({
        'otp': otp,
        'created_at': Timestamp.now(),
      });

      LogService.i("Emailga yuborilgan OTP: $otp");

      emit(OtpSentSuccess(event.email));
    } catch (e) {
      emit(ForgotPasswordError("OTP yuborishda xatolik: $e"));
    }
  }

  Future<void> _verifyOtp(
      VerifyOtpEvent event, Emitter<ForgotPasswordState> emit) async {
    emit(ForgotPasswordLoading());
    try {
      if (event.otp.length != 4) {
        emit(ForgotPasswordError("OTP 4 xonali bo‘lishi kerak"));
        return;
      }

      final userQuery = await _firestore
          .collection('users')
          .where('email', isEqualTo: event.email)
          .get();

      if (userQuery.docs.isEmpty) {
        emit(ForgotPasswordError("Bunday email ro'yxatdan o'tmagan"));
        return;
      }

      final userId = userQuery.docs.first.id;

      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('otp_codes')
          .doc('code')
          .get();

      final data = doc.data();

      if (data == null || data['otp'] != event.otp) {
        emit(ForgotPasswordError("OTP noto‘g‘ri"));
        return;
      }

      emit(OtpVerifiedSuccess(event.email));
    } catch (e) {
      emit(ForgotPasswordError("OTP tekshirishda xatolik: $e"));
    }
  }

  Future<void> _resetPassword(
      ResetPasswordEvent event, Emitter<ForgotPasswordState> emit) async {
    emit(ForgotPasswordLoading());
    try {
      if (event.newPassword != event.confirmPassword) {
        emit(ForgotPasswordError("Passwords do not match!"));
        return;
      }

      final userQuery = await _firestore
          .collection('users')
          .where('email', isEqualTo: event.email)
          .get();

      if (userQuery.docs.isEmpty) {
        emit(ForgotPasswordError("User with this email not found!"));
        return;
      }

      final userId = userQuery.docs.first.id;

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('otp_codes')
          .doc('code')
          .delete();

      await _firestore.collection('users').doc(userId).update({
        'password': event.newPassword,
      });

      await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.newPassword,
      );

      emit(PasswordResetSuccess());
    } catch (e) {
      emit(ForgotPasswordError("Error changing password: $e"));
    }
  }
}
