import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    throw UnsupportedError(
      'DefaultFirebaseOptions not configured yet.\n'
      'Run: flutterfire configure\n'
      'Or create a Firebase project at console.firebase.google.com\n'
      'then create firebase_options.dart with your project config.',
    );
  }
}
