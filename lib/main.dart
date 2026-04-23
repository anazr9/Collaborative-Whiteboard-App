import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cola_draw/data/repositories/drawing_repository.dart';
import 'package:cola_draw/data/services/auth_service.dart';
import 'package:cola_draw/features/drawing/view/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await AuthService().signInAnonymously();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provide the repository and cubit to the widget tree.
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => AuthService()),
        RepositoryProvider(
          create: (context) =>
              DrawingRepository(firestore: FirebaseFirestore.instance),
        ),
      ],
      child: MaterialApp(
        title: 'Collaborative Whiteboard',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.dark,
        ),
        home: const HomePage(),
      ),
    );
  }
}
