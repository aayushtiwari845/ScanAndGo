import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBjV2-K2Nq8p4qvrkqB40JHanU9g0DFYhc",
            authDomain: "sihhackathon-471320.firebaseapp.com",
            projectId: "sihhackathon-471320",
            storageBucket: "sihhackathon-471320.firebasestorage.app",
            messagingSenderId: "879077504853",
            appId: "1:879077504853:web:b0597a1d80b2a6cc0ba1dc"));
  } else {
    await Firebase.initializeApp();
  }
}
