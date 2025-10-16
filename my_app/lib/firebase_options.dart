import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD...',
    appId: '1:123456:android:abc',
    messagingSenderId: '123456',
    projectId: 'todo-flutter-app',
    storageBucket: 'todo-flutter-app.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD...',
    appId: '1:123456:ios:def',
    messagingSenderId: '123456',
    projectId: 'todo-flutter-app',
    storageBucket: 'todo-flutter-app.appspot.com',
    iosBundleId: 'com.example.todoFirebaseApp',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD...',
    appId: '1:123456:web:ghi',
    messagingSenderId: '123456',
    projectId: 'todo-flutter-app',
    authDomain: 'todo-flutter-app.firebaseapp.com',
    storageBucket: 'todo-flutter-app.appspot.com',
  );
}
