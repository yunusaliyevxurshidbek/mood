import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

Future<UserCredential> signInWithGoogle() async {
  final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

  final GoogleSignInAuthentication? googleAuth =
      await googleUser?.authentication;

  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth?.accessToken,
    idToken: googleAuth?.idToken,
  );
  return await FirebaseAuth.instance.signInWithCredential(credential);
}

// Future<UserCredential> signInWithFacebook() async {
//   final LoginResult loginResult = await FacebookAuth.instance.login();

//   final OAuthCredential facebookAuthCredential =
//       FacebookAuthProvider.credential(
//           loginResult.accessToken?.tokenString ?? "");

//   return FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
// }

Future<bool> signOutFromGoogle() async {
  try {
    await FirebaseAuth.instance.signOut();
    return true;
  } on Exception catch (_) {
    return false;
  }
}
