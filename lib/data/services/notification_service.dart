import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static Future<void> initialize() async {
    // Solicita permisos para mostrar notificaciones
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // Este Token es el que usarás en la consola de Firebase para enviar el mensaje
      String? token = await _messaging.getToken();
      print("TOKEN PARA PROBAR EN FIREBASE: $token");
    }
  }
}