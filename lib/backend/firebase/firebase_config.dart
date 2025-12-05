import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAjYdMjHTnVZTiKx_YfPk9LHi7a81G-cwk",
            authDomain: "projeto-estagio-a1395.firebaseapp.com",
            projectId: "projeto-estagio-a1395",
            storageBucket: "projeto-estagio-a1395.firebasestorage.app",
            messagingSenderId: "165325188309",
            appId: "1:165325188309:web:3dc8b96ca05cb1f275065c",
            measurementId: "G-9B57Q6YEL9"));
  } else {
    await Firebase.initializeApp();
  }
}
