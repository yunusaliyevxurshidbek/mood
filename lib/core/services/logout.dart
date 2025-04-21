import 'package:firebase_auth/firebase_auth.dart';

Future<void> logoutOnStartup() async {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  if (_auth.currentUser != null) {
    await _auth.signOut();
    print('User logged out on app startup');
  }
}
