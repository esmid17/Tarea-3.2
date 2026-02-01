import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';
import 'presentation/views/chat_screen.dart';
// 1. Asegúrate de crear este archivo en lib/data/services/
import 'data/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print('Firebase inicializado correctamente');

    // 2. Inicializar el servicio de notificaciones FCM
    // Esto pedirá permisos y mostrará el Token en la consola
    await NotificationService.initialize();

  } catch (e) {
    if (e.toString().contains('duplicate-app')) {
      print('Firebase ya estaba inicializado (usando instancia existente)');
    } else {
      print('Error inicializando Firebase: $e');
    }
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat Firebase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ChatScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}