import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Firebase is not configured for Linux.',
        );
      case TargetPlatform.fuchsia:
        throw UnsupportedError('Firebase is not configured for Fuchsia.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDB3e7Y8Hd8oJCkvyqklwt9PRpqqYj8NAc',
    appId: '1:754459635165:web:467c31d1d27ef0d6ca1a34',
    messagingSenderId: '754459635165',
    projectId: 'notesphere-8a587',
    authDomain: 'notesphere-8a587.firebaseapp.com',
    storageBucket: 'notesphere-8a587.firebasestorage.app',
    measurementId: 'G-VWWSB9QFLM',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBlNWspo6ym2VbSzWsuZj4dZlbMFZJplQ4',
    appId: '1:754459635165:android:245f6c72153af901ca1a34',
    messagingSenderId: '754459635165',
    projectId: 'notesphere-8a587',
    storageBucket: 'notesphere-8a587.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCopoGbG-q26IZJTLw_71Al7ts7Zx9Kws4',
    appId: '1:754459635165:ios:8f6678c928e25774ca1a34',
    messagingSenderId: '754459635165',
    projectId: 'notesphere-8a587',
    storageBucket: 'notesphere-8a587.firebasestorage.app',
    iosBundleId: 'com.appcrew.notesphere',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCopoGbG-q26IZJTLw_71Al7ts7Zx9Kws4',
    appId: '1:754459635165:ios:8f6678c928e25774ca1a34',
    messagingSenderId: '754459635165',
    projectId: 'notesphere-8a587',
    storageBucket: 'notesphere-8a587.firebasestorage.app',
    iosBundleId: 'com.appcrew.notesphere',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDB3e7Y8Hd8oJCkvyqklwt9PRpqqYj8NAc',
    appId: '1:754459635165:web:3c4ed0c7ad29c08eca1a34',
    messagingSenderId: '754459635165',
    projectId: 'notesphere-8a587',
    authDomain: 'notesphere-8a587.firebaseapp.com',
    storageBucket: 'notesphere-8a587.firebasestorage.app',
    measurementId: 'G-B3N4T8LKCL',
  );
}
