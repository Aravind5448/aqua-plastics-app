import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authState => _auth.authStateChanges();

  Future<User?> signInWithPhone(
      String phoneNumber, String smsCode, String verificationId) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    final result = await _auth.signInWithCredential(credential);
    return result.user;
  }

  Future<String> verifyPhoneNumber(String phoneNumber) async {
    String? verificationId;
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (credential) async {
        await _auth.signInWithCredential(credential);
      },
      codeSent: (id, resendToken) {
        verificationId = id;
      },
      codeAutoRetrievalTimeout: (id) {},
      verificationFailed: (e) => throw e,
    );
    while (verificationId == null) {
      await Future.delayed(const Duration(milliseconds: 100));
    }
    return verificationId!;
  }

  Future<void> signOut() => _auth.signOut();
}
