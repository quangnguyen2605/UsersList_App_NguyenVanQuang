// File generated for Firebase project: usersList
// Project ID: userslist-9d810

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCTuXqXjL2z6Q8rKqYmF4nH5pJ8kL3vW2c',
    appId: '1:370509095906:web:abc123def456ghi789',
    messagingSenderId: '370509095906',
    projectId: 'userslist-9d810',
    authDomain: 'userslist-9d810.firebaseapp.com',
    storageBucket: 'userslist-9d810.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCTuXqXjL2z6Q8rKqYmF4nH5pJ8kL3vW2c',
    appId: '1:370509095906:android:abc123def456ghi789',
    messagingSenderId: '370509095906',
    projectId: 'userslist-9d810',
    storageBucket: 'userslist-9d810.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCTuXqXjL2z6Q8rKqYmF4nH5pJ8kL3vW2c',
    appId: '1:370509095906:ios:abc123def456ghi789',
    messagingSenderId: '370509095906',
    projectId: 'userslist-9d810',
    storageBucket: 'userslist-9d810.appspot.com',
    iosBundleId: 'com.example.api',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCTuXqXjL2z6Q8rKqYmF4nH5pJ8kL3vW2c',
    appId: '1:370509095906:macos:abc123def456ghi789',
    messagingSenderId: '370509095906',
    projectId: 'userslist-9d810',
    storageBucket: 'userslist-9d810.appspot.com',
    iosBundleId: 'com.example.api',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCTuXqXjL2z6Q8rKqYmF4nH5pJ8kL3vW2c',
    appId: '1:370509095906:windows:abc123def456ghi789',
    messagingSenderId: '370509095906',
    projectId: 'userslist-9d810',
    authDomain: 'userslist-9d810.firebaseapp.com',
    storageBucket: 'userslist-9d810.appspot.com',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyCTuXqXjL2z6Q8rKqYmF4nH5pJ8kL3vW2c',
    appId: '1:370509095906:linux:abc123def456ghi789',
    messagingSenderId: '370509095906',
    projectId: 'userslist-9d810',
    authDomain: 'userslist-9d810.firebaseapp.com',
    storageBucket: 'userslist-9d810.appspot.com',
  );
}
