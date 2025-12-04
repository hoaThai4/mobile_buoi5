import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return android;
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return ios;
    }
    if (defaultTargetPlatform == TargetPlatform.windows) {
      return windows;
    }
    if (defaultTargetPlatform == TargetPlatform.linux) {
      return linux;
    }
    if (defaultTargetPlatform == TargetPlatform.macOS) {
      return macos;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBtzZUGCgUchpbvTWriTlQNu5d2YWUUhOw',
    appId: '1:415851049115:android:d490025430b6728af5563e',
    messagingSenderId: '415851049115',
    projectId: 'flutter-app-tutorial-f9252',
    storageBucket: 'flutter-app-tutorial-f9252.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyA50AZcZBzxSB59WbEjRmtaE3YUCpR-20E',
    appId: '1:415851049115:ios:16128c2d7b854b08f5563e',
    messagingSenderId: '415851049115',
    projectId: 'flutter-app-tutorial-f9252',
    storageBucket: 'flutter-app-tutorial-f9252.firebasestorage.app',
    iosBundleId: 'com.example.photoSocialApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyA50AZcZBzxSB59WbEjRmtaE3YUCpR-20E',
    appId: '1:415851049115:ios:16128c2d7b854b08f5563e',
    messagingSenderId: '415851049115',
    projectId: 'flutter-app-tutorial-f9252',
    storageBucket: 'flutter-app-tutorial-f9252.firebasestorage.app',
    iosBundleId: 'com.example.photoSocialApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBUPpDMRvTVTzxfF1_8Ou9Ysr7fNFNNyFY',
    appId: '1:415851049115:web:6d7b6a6cb0de48b0f5563e',
    messagingSenderId: '415851049115',
    projectId: 'flutter-app-tutorial-f9252',
    authDomain: 'flutter-app-tutorial-f9252.firebaseapp.com',
    storageBucket: 'flutter-app-tutorial-f9252.firebasestorage.app',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyBEPSpFQJ2zXXnR3B_B_XXXXXXXXXXXXX',
    appId: '1:1234567890:linux:abcdefghijklmnopqrst',
    messagingSenderId: '1234567890',
    projectId: 'photo-sharing-app',
    storageBucket: 'photo-sharing-app.appspot.com',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBUPpDMRvTVTzxfF1_8Ou9Ysr7fNFNNyFY',
    appId: '1:415851049115:web:043eb235037be4d1f5563e',
    messagingSenderId: '415851049115',
    projectId: 'flutter-app-tutorial-f9252',
    authDomain: 'flutter-app-tutorial-f9252.firebaseapp.com',
    storageBucket: 'flutter-app-tutorial-f9252.firebasestorage.app',
  );

}