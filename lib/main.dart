//importamos el paquete principal de flutter
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'; //Importa esto para usar kIsWeb




// Punto de entrada principal de la aplicación
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyBQxpK0mqeMR3yjy-QugnlSDq3c0CCbXM4",
          authDomain: "app-firebase-267b1.firebaseapp.com",
          projectId: "app-firebase-267b1",
          storageBucket: "app-firebase-267b1.firebasestorage.app",
          messagingSenderId: "119612179597",
          appId: "1:119612179597:web:35b73d985a43962b32cec4",
          measurementId: "G-87ESLJQLZ7"
      ),
    );
  } else {
    await Firebase.initializeApp();
  }
// runApp inicializa y ejecuta la aplicacion
  runApp(const MyApp());
}


// Clase principal de la aplicación, que extiende StatelessWidget (no tiene estado)
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    // MaterialApp es un widget que configura la aplicación con Material Design
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi App con Firebase',
      theme: ThemeData(primarySwatch: Colors.blue,),
      home: const HomeScreen(), // Pantalla principal de la aplicación
    );
  }
}