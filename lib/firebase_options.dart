import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    if (defaultTargetPlatform == TargetPlatform.android) return android;
    throw UnsupportedError('Use Android or web for this project.');
  }

  static const web = FirebaseOptions(
    apiKey: 'AIzaSyAV40j3TsZp9Dulk1hodw9a3Umhggd3Mkw',
    appId: '1:317049156569:web:2f3ffb765a7f894b355fc8',
    messagingSenderId: '317049156569',
    projectId: 'bizcard-cloud-110b2',
    authDomain: 'bizcard-cloud-110b2.firebaseapp.com',
    storageBucket: 'bizcard-cloud-110b2.firebasestorage.app',
  );

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyCB-SqUYOoAI36oufz7bRn4YW1Hq0HDr_s',
    appId: '1:317049156569:android:89bf85c198808769355fc8',
    messagingSenderId: '317049156569',
    projectId: 'bizcard-cloud-110b2',
    storageBucket: 'bizcard-cloud-110b2.firebasestorage.app',
  );
}
