import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

/// Servicio para manejar notificaciones locales y push
class NotificationService {
  static NotificationService? _instance;
  static NotificationService get instance => _instance ??= NotificationService._();
  
  NotificationService._();

  late FlutterLocalNotificationsPlugin _localNotifications;
  late FirebaseMessaging _firebaseMessaging;

  /// Inicializa el servicio de notificaciones
  static Future<void> initialize() async {
    try {
      final service = NotificationService.instance;
      await service._initializeLocalNotifications();
      await service._initializeFirebaseMessaging();
      print('✅ Servicio de notificaciones inicializado');
    } catch (e) {
      print('❌ Error inicializando servicio de notificaciones: $e');
    }
  }

  /// Inicializa las notificaciones locales
  Future<void> _initializeLocalNotifications() async {
    _localNotifications = FlutterLocalNotificationsPlugin();

    // Configuración para Android
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Configuración para iOS
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Crear canales de notificación para Android
    if (Platform.isAndroid) {
      await _createNotificationChannels();
    }
  }

  /// Inicializa Firebase Messaging
  Future<void> _initializeFirebaseMessaging() async {
    _firebaseMessaging = FirebaseMessaging.instance;

    // Solicitar permisos
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    // Configurar manejo de mensajes
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);
    
    // Verificar mensaje inicial
    RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageOpenedApp(initialMessage);
    }
  }

  /// Crea canales de notificación para Android
  Future<void> _createNotificationChannels() async {
    const List<AndroidNotificationChannel> channels = [
      AndroidNotificationChannel(
        'territory_conquest',
        'Conquista de Territorios',
        description: 'Notificaciones sobre conquista y defensa de territorios',
        importance: Importance.high,
        sound: RawResourceAndroidNotificationSound('conquest_sound'),
      ),
      AndroidNotificationChannel(
        'activity_tracking',
        'Seguimiento de Actividad',
        description: 'Notificaciones durante actividades deportivas',
        importance: Importance.defaultImportance,
      ),
      AndroidNotificationChannel(
        'social_interactions',
        'Interacciones Sociales',
        description: 'Mensajes, invitaciones y eventos sociales',
        importance: Importance.defaultImportance,
      ),
      AndroidNotificationChannel(
        'achievements',
        'Logros y Recompensas',
        description: 'Notificaciones de logros desbloqueados',
        importance: Importance.high,
        sound: RawResourceAndroidNotificationSound('achievement_sound'),
      ),
      AndroidNotificationChannel(
        'health_reminders',
        'Recordatorios de Salud',
        description: 'Consejos de salud y recordatorios de actividad',
        importance: Importance.low,
      ),
    ];

    for (final channel in channels) {
      await _localNotifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);
    }
  }

  /// Maneja notificaciones cuando se tocan
  void _onNotificationTapped(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null) {
      _handleNotificationAction(payload);
    }
  }

  /// Maneja mensajes de Firebase en primer plano
  void _handleForegroundMessage(RemoteMessage message) {
    // Mostrar notificación local cuando la app está en primer plano
    showNotification(
      title: message.notification?.title ?? 'TRB',
      body: message.notification?.body ?? '',
      payload: message.data.toString(),
      channelId: _getChannelIdFromType(message.data['type']),
    );
  }

  /// Maneja mensajes cuando la app se abre desde notificación
  void _handleMessageOpenedApp(RemoteMessage message) {
    _handleNotificationAction(message.data.toString());
  }

  /// Maneja acciones de notificación
  void _handleNotificationAction(String payload) {
    // TODO: Implementar navegación basada en el payload
    print('📱 Acción de notificación: $payload');
  }

  /// Obtiene el ID del canal basado en el tipo de notificación
  String _getChannelIdFromType(String? type) {
    switch (type) {
      case 'territory':
        return 'territory_conquest';
      case 'activity':
        return 'activity_tracking';
      case 'social':
        return 'social_interactions';
      case 'achievement':
        return 'achievements';
      case 'health':
        return 'health_reminders';
      default:
        return 'territory_conquest';
    }
  }

  // ========================================
  // MÉTODOS PÚBLICOS
  // ========================================

  /// Muestra una notificación local
  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
    String channelId = 'territory_conquest',
    int id = 0,
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'territory_conquest',
      'Conquista de Territorios',
      channelDescription: 'Notificaciones sobre conquista y defensa de territorios',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      id,
      title,
      body,
      details,
      payload: payload,
    );
  }

  /// Programa una notificación para más tarde
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    String channelId = 'territory_conquest',
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'territory_conquest',
      'Conquista de Territorios',
      channelDescription: 'Notificaciones sobre conquista y defensa de territorios',
      importance: Importance.high,
      priority: Priority.high,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.schedule(
      id,
      title,
      body,
      scheduledDate,
      details,
      payload: payload,
    );
  }

  /// Cancela una notificación programada
  Future<void> cancelNotification(int id) async {
    await _localNotifications.cancel(id);
  }

  /// Cancela todas las notificaciones
  Future<void> cancelAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  // ========================================
  // NOTIFICACIONES ESPECÍFICAS DE TRB
  // ========================================

  /// Notificación de territorio conquistado
  Future<void> showTerritoryConqueredNotification({
    required String territoryName,
    required int pointsEarned,
  }) async {
    await showNotification(
      title: '🏆 ¡Territorio Conquistado!',
      body: 'Has conquistado $territoryName y ganado $pointsEarned puntos',
      channelId: 'territory_conquest',
      payload: 'territory_conquered:$territoryName',
    );
  }

  /// Notificación de territorio bajo ataque
  Future<void> showTerritoryUnderAttackNotification({
    required String territoryName,
    required String attackerName,
  }) async {
    await showNotification(
      title: '⚔️ ¡Territorio Bajo Ataque!',
      body: '$attackerName está atacando tu territorio $territoryName',
      channelId: 'territory_conquest',
      payload: 'territory_attack:$territoryName',
    );
  }

  /// Notificación de territorio perdido
  Future<void> showTerritoryLostNotification({
    required String territoryName,
    required String conquerorName,
  }) async {
    await showNotification(
      title: '💔 Territorio Perdido',
      body: '$conquerorName ha conquistado tu territorio $territoryName',
      channelId: 'territory_conquest',
      payload: 'territory_lost:$territoryName',
    );
  }

  /// Notificación de logro desbloqueado
  Future<void> showAchievementUnlockedNotification({
    required String achievementName,
    required String description,
  }) async {
    await showNotification(
      title: '🎉 ¡Logro Desbloqueado!',
      body: '$achievementName: $description',
      channelId: 'achievements',
      payload: 'achievement:$achievementName',
    );
  }

  /// Notificación de actividad completada
  Future<void> showActivityCompletedNotification({
    required String activityType,
    required double distance,
    required Duration duration,
    required int pointsEarned,
  }) async {
    final distanceStr = distance >= 1000 
        ? '${(distance / 1000).toStringAsFixed(1)} km'
        : '${distance.toInt()} m';
    
    final durationStr = duration.inHours > 0
        ? '${duration.inHours}h ${duration.inMinutes % 60}m'
        : '${duration.inMinutes}m ${duration.inSeconds % 60}s';

    await showNotification(
      title: '✅ Actividad Completada',
      body: '$activityType: $distanceStr en $durationStr (+$pointsEarned puntos)',
      channelId: 'activity_tracking',
      payload: 'activity_completed:$activityType',
    );
  }

  /// Notificación de invitación a evento
  Future<void> showEventInvitationNotification({
    required String eventName,
    required String inviterName,
    required DateTime eventDate,
  }) async {
    await showNotification(
      title: '📅 Invitación a Evento',
      body: '$inviterName te ha invitado a $eventName',
      channelId: 'social_interactions',
      payload: 'event_invitation:$eventName',
    );
  }

  /// Notificación de mensaje de clan
  Future<void> showClanMessageNotification({
    required String clanName,
    required String senderName,
    required String message,
  }) async {
    await showNotification(
      title: '💬 Mensaje de $clanName',
      body: '$senderName: $message',
      channelId: 'social_interactions',
      payload: 'clan_message:$clanName',
    );
  }

  /// Recordatorio de actividad diaria
  Future<void> scheduleActivityReminder({
    required DateTime reminderTime,
  }) async {
    await scheduleNotification(
      id: 1001,
      title: '🏃‍♂️ ¡Hora de Moverse!',
      body: 'No olvides conquistar nuevos territorios hoy',
      scheduledDate: reminderTime,
      channelId: 'health_reminders',
      payload: 'daily_reminder',
    );
  }

  /// Recordatorio de defensa territorial
  Future<void> scheduleTerritoryDefenseReminder({
    required String territoryName,
    required DateTime defenseEndTime,
  }) async {
    // Programar recordatorio 1 hora antes de que expire la defensa
    final reminderTime = defenseEndTime.subtract(const Duration(hours: 1));
    
    if (reminderTime.isAfter(DateTime.now())) {
      await scheduleNotification(
        id: territoryName.hashCode,
        title: '🛡️ Defensa Territorial',
        body: 'Tu territorio $territoryName estará desprotegido en 1 hora',
        scheduledDate: reminderTime,
        channelId: 'territory_conquest',
        payload: 'defense_reminder:$territoryName',
      );
    }
  }

  /// Obtiene el token FCM para notificaciones push
  Future<String?> getFCMToken() async {
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      print('❌ Error obteniendo token FCM: $e');
      return null;
    }
  }

  /// Suscribe a un tópico de notificaciones
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      print('✅ Suscrito al tópico: $topic');
    } catch (e) {
      print('❌ Error suscribiéndose al tópico $topic: $e');
    }
  }

  /// Desuscribe de un tópico de notificaciones
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      print('✅ Desuscrito del tópico: $topic');
    } catch (e) {
      print('❌ Error desuscribiéndose del tópico $topic: $e');
    }
  }
}