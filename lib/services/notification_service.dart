import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> inicializar() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(
  settings: const InitializationSettings(android: android),
);

    // Pide permiso de notificaciones en Android 13 o superior
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> mostrarRecordatorio(int id, String titulo, String materia) async {
    const detalles = NotificationDetails(
      android: AndroidNotificationDetails(
        'unitask_canal',
        'Recordatorios UniTask',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    await _plugin.show(
  id: id,
  title: 'Recordatorio: $titulo',
  body: 'Materia: $materia',
  notificationDetails: detalles,
);
  }

  static Future<void> cancelar(int id) async {
    await _plugin.cancel(id: id);
  }
}