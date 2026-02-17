import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:fixon/core/utiles/app_logger.dart';

class GoogleAuth {
  final _googleSignIn = GoogleSignIn(
    serverClientId:
        '243110209503-knep4m5o32sfli16sl6s16hi00vjqu84.apps.googleusercontent.com',
  );

  Future signIn() async {
    try {
      // Check if user is already signed in
      GoogleSignInAccount? currentUser = _googleSignIn.currentUser;
      if (currentUser != null) {
        await _googleSignIn.signOut();
      }

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        AppLogger.log('User cancelled Google Sign In');
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      if (googleAuth.accessToken == null || googleAuth.idToken == null) {
        AppLogger.logError('Google Sign In failed: Missing tokens', null);
        return null;
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      final String? idToken = await userCredential.user?.getIdToken();
      AppLogger.log('Google Sign In successful, idToken: $idToken');

      return idToken;
    } catch (e) {
      AppLogger.logError('خطأ في Google Sign In', e);
      throw Exception('failedToSignInWithGoogle'.tr());
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await FirebaseAuth.instance.signOut();
      AppLogger.log('Google Sign Out successful');
    } catch (e) {
      AppLogger.logError('خطأ في Google Sign Out', e);
    }
  }
}
