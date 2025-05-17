import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../core/services/get_device_info.dart';
import '../../core/services/log_service.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  Future<void> signUp({required String email, required String password}) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'email': email,
        'password': password,
        'createdAt': DateTime.now().toString(),
        'userId': userCredential.user!.uid,
        'lastLoginAt': DateTime.now().toString(),
        'signUpMethod': 'email',
        'name': null,
        "gender": null,
        'age': null,
        'emojiThemeId': null,
        'colorPaletteId': null,
        'recordTypeId': null,
        'reminderHour': null,
        'reminderMinute': null,
        "socialId": null,
        'personalizing': null,
        "birthDate": null,
        "phoneNumber": null,
        "profilePhoto": null,
      }, SetOptions(merge: true));

      LogService.i("User data saved in Firestore");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw Exception('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        throw Exception('An account already exists for that email.');
      } else {
        throw Exception(e.message);
      }
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  Future<bool> signInUser(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = userCredential.user;
      if (user == null) {
        throw Exception("Authentication failed!");
      }

      DocumentSnapshot userDoc =
          await _firestore.collection("users").doc(user.uid).get();

      if (userDoc.exists) {
        return true;
      } else {
        throw Exception("Foydalanuvchi Firestore’da topilmadi!");
      }
    } catch (e) {
      throw Exception("Xatolik: ${e.toString()}");
    }
  }

  Future<void> checkUserData(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      LogService.e("User not logged in!");
      return;
    }

    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (userDoc.exists) {
      final data = userDoc.data();

      if (data != null) {
        if (data['name'] == null) {
          LogService.e("SetUp Data not found!");
          context.push("/setup");
        } else {
          LogService.i("SetUp Data exist!");
        }
      }
    } else {
      LogService.e("User Data not found!");
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'email': user.email,
          'createdAt': DateTime.now().toString(),
          'userId': user.uid,
          'lastLoginAt': DateTime.now().toString(),
          'signUpMethod': 'google',
        }, SetOptions(merge: true));

        LogService.i("User signed in with Google: ${user.email}");
      }
    } catch (e) {
      throw Exception("Google sign-in failed: $e");
    }
  }

  Future<void> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success) {
        final AccessToken? accessToken = result.accessToken;

        if (accessToken == null) {
          throw Exception("Facebook access token is null");
        }

        final String fbToken = accessToken.token;

        final AuthCredential credential =
            FacebookAuthProvider.credential(fbToken);
        final UserCredential userCredential =
            await FirebaseAuth.instance.signInWithCredential(credential);
        final User? user = userCredential.user;

        if (user != null) {
          await _firestore.collection('users').doc(user.uid).set({
            'email': user.email,
            'createdAt': DateTime.now().toString(),
            'userId': user.uid,
            'lastLoginAt': DateTime.now().toString(),
            'signUpMethod': 'facebook',
          }, SetOptions(merge: true));
          print("Facebook sign-in success: ${user.email}");
        }
      } else {
        throw Exception("Facebook sign-in failed: ${result.message}");
      }
    } catch (e) {
      print("Facebook sign-in error: $e");
    }
  }
}
