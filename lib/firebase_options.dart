import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // Web için değerler
      return const FirebaseOptions(
        apiKey: 'AIzaSyAjGktw8okc9KU1IQKvqXQ9j1fgi4i2dXM', // Android'den
        appId: '1:95263229658:web:e0a694c6ad682b7a7cc7e3', // Android Web appId (firebase console'dan al)
        messagingSenderId: '95263229658',
        projectId: 'stilepwa',
        authDomain: 'stilepwa.firebaseapp.com',
        storageBucket: 'stilepwa.firebasestorage.app',
        measurementId: 'G-XXXXXXXXXX', // web için opsiyonel
      );
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      // Android için değerler
      return const FirebaseOptions(
        apiKey: 'AIzaSyAjGktw8okc9KU1IQKvqXQ9j1fgi4i2dXM',
        appId: '1:95263229658:android:e0a694c6ad682b7a7cc7e3',
        messagingSenderId: '95263229658',
        projectId: 'stilepwa',
        storageBucket: 'stilepwa.firebasestorage.app',
      );
    } else if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      // iOS / macOS için değerler
      return const FirebaseOptions(
        apiKey: 'AIzaSyC_qLClsYeyWtcE9zmRMxG6hUxv6QBQhuQ',
        appId: '1:95263229658:ios:24b145294fc00c287cc7e3',
        messagingSenderId: '95263229658',
        projectId: 'stilepwa',
        storageBucket: 'stilepwa.firebasestorage.app',
      );
    } else {
      throw UnsupportedError(
        'Bu platform için Firebase desteklenmiyor',
      );
    }
  }
}
