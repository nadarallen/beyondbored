import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dataconnect_generated/dataconnect.dart'; // Data Connect SDK
import 'firebase_options.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Connect Firestore to emulator
  FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 8080);

  // Initialize Data Connect SDK
  await DataConnect.initialize(
    apiKey:
        'YOUR_API_KEY', // You can generate this from Firebase console if needed
    projectId: 'beyondbored-6cf42',
  );

  // Connect Data Connect to local emulator
  DataConnect.useEmulator(host: '127.0.0.1', port: 9399);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BeyondBored',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}
