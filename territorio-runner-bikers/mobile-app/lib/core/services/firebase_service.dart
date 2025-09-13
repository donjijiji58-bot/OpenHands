import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

/// Servicio principal para manejar todas las funcionalidades de Firebase
class FirebaseService {
  static FirebaseService? _instance;
  static FirebaseService get instance => _instance ??= FirebaseService._();
  
  FirebaseService._();

  // Instancias de Firebase
  late FirebaseAuth _auth;
  late FirebaseDatabase _database;
  late FirebaseStorage _storage;
  late FirebaseMessaging _messaging;
  late FirebaseAnalytics _analytics;
  late FirebaseCrashlytics _crashlytics;

  // Getters para acceder a las instancias
  FirebaseAuth get auth => _auth;
  FirebaseDatabase get database => _database;
  FirebaseStorage get storage => _storage;
  FirebaseMessaging get messaging => _messaging;
  FirebaseAnalytics get analytics => _analytics;
  FirebaseCrashlytics get crashlytics => _crashlytics;

  /// Inicializa todos los servicios de Firebase
  static Future<void> initialize() async {
    try {
      // Inicializar Firebase Core
      await Firebase.initializeApp();
      
      final service = FirebaseService.instance;
      
      // Inicializar servicios individuales
      service._auth = FirebaseAuth.instance;
      service._database = FirebaseDatabase.instance;
      service._storage = FirebaseStorage.instance;
      service._messaging = FirebaseMessaging.instance;
      service._analytics = FirebaseAnalytics.instance;
      service._crashlytics = FirebaseCrashlytics.instance;
      
      // Configurar base de datos para trabajar offline
      service._database.setPersistenceEnabled(true);
      service._database.setPersistenceCacheSizeBytes(10000000); // 10MB
      
      // Configurar Analytics
      await service._analytics.setAnalyticsCollectionEnabled(true);
      
      // Configurar Crashlytics
      await service._crashlytics.setCrashlyticsCollectionEnabled(true);
      
      // Configurar mensajería
      await service._setupMessaging();
      
      print('✅ Firebase inicializado correctamente');
    } catch (e) {
      print('❌ Error inicializando Firebase: $e');
      rethrow;
    }
  }

  /// Configura Firebase Messaging para notificaciones push
  Future<void> _setupMessaging() async {
    try {
      // Solicitar permisos para notificaciones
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
        print('✅ Permisos de notificación concedidos');
        
        // Obtener token FCM
        String? token = await _messaging.getToken();
        if (token != null) {
          print('📱 FCM Token: $token');
          // TODO: Enviar token al servidor
        }
        
        // Configurar manejo de mensajes en primer plano
        FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
        
        // Configurar manejo de mensajes cuando la app se abre desde notificación
        FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);
        
        // Verificar si la app se abrió desde una notificación
        RemoteMessage? initialMessage = await _messaging.getInitialMessage();
        if (initialMessage != null) {
          _handleMessageOpenedApp(initialMessage);
        }
      } else {
        print('❌ Permisos de notificación denegados');
      }
    } catch (e) {
      print('❌ Error configurando mensajería: $e');
    }
  }

  /// Maneja mensajes recibidos cuando la app está en primer plano
  void _handleForegroundMessage(RemoteMessage message) {
    print('📨 Mensaje recibido en primer plano: ${message.notification?.title}');
    
    // TODO: Mostrar notificación local o actualizar UI
    _analytics.logEvent(
      name: 'notification_received',
      parameters: {
        'title': message.notification?.title ?? '',
        'body': message.notification?.body ?? '',
        'type': message.data['type'] ?? 'unknown',
      },
    );
  }

  /// Maneja mensajes cuando la app se abre desde una notificación
  void _handleMessageOpenedApp(RemoteMessage message) {
    print('📱 App abierta desde notificación: ${message.notification?.title}');
    
    // TODO: Navegar a la pantalla correspondiente según el tipo de notificación
    _analytics.logEvent(
      name: 'notification_opened',
      parameters: {
        'title': message.notification?.title ?? '',
        'body': message.notification?.body ?? '',
        'type': message.data['type'] ?? 'unknown',
      },
    );
  }

  // ========================================
  // MÉTODOS DE AUTENTICACIÓN
  // ========================================

  /// Obtiene el usuario actual
  User? get currentUser => _auth.currentUser;

  /// Stream del estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Inicia sesión con email y contraseña
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      await _analytics.logLogin(loginMethod: 'email');
      return credential;
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Registra un nuevo usuario con email y contraseña
  Future<UserCredential> createUserWithEmailAndPassword(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      await _analytics.logSignUp(signUpMethod: 'email');
      return credential;
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Cierra la sesión del usuario actual
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _analytics.logEvent(name: 'logout');
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Envía email de restablecimiento de contraseña
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      await _analytics.logEvent(name: 'password_reset_requested');
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  // ========================================
  // MÉTODOS DE BASE DE DATOS
  // ========================================

  /// Referencia a la base de datos
  DatabaseReference get databaseRef => _database.ref();

  /// Obtiene datos de un path específico
  Future<DataSnapshot> getData(String path) async {
    try {
      final snapshot = await databaseRef.child(path).get();
      return snapshot;
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Guarda datos en un path específico
  Future<void> setData(String path, Map<String, dynamic> data) async {
    try {
      await databaseRef.child(path).set(data);
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Actualiza datos en un path específico
  Future<void> updateData(String path, Map<String, dynamic> data) async {
    try {
      await databaseRef.child(path).update(data);
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Elimina datos de un path específico
  Future<void> removeData(String path) async {
    try {
      await databaseRef.child(path).remove();
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Escucha cambios en tiempo real en un path específico
  Stream<DatabaseEvent> listenToData(String path) {
    return databaseRef.child(path).onValue;
  }

  // ========================================
  // MÉTODOS DE ALMACENAMIENTO
  // ========================================

  /// Sube un archivo al almacenamiento
  Future<String> uploadFile(String path, List<int> data, {String? contentType}) async {
    try {
      final ref = _storage.ref().child(path);
      final metadata = SettableMetadata(contentType: contentType);
      
      final uploadTask = ref.putData(data, metadata);
      final snapshot = await uploadTask;
      
      final downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Descarga un archivo del almacenamiento
  Future<List<int>> downloadFile(String path) async {
    try {
      final ref = _storage.ref().child(path);
      final data = await ref.getData();
      return data!;
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  /// Elimina un archivo del almacenamiento
  Future<void> deleteFile(String path) async {
    try {
      final ref = _storage.ref().child(path);
      await ref.delete();
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      rethrow;
    }
  }

  // ========================================
  // MÉTODOS DE ANALYTICS
  // ========================================

  /// Registra un evento personalizado
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    try {
      await _analytics.logEvent(name: name, parameters: parameters);
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
    }
  }

  /// Establece propiedades del usuario
  Future<void> setUserProperties(Map<String, String> properties) async {
    try {
      for (final entry in properties.entries) {
        await _analytics.setUserProperty(name: entry.key, value: entry.value);
      }
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
    }
  }

  /// Establece el ID del usuario
  Future<void> setUserId(String userId) async {
    try {
      await _analytics.setUserId(id: userId);
      await _crashlytics.setUserIdentifier(userId);
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
    }
  }

  // ========================================
  // MÉTODOS ESPECÍFICOS DE TRB
  // ========================================

  /// Guarda una actividad deportiva
  Future<void> saveActivity(Map<String, dynamic> activityData) async {
    final userId = currentUser?.uid;
    if (userId == null) throw Exception('Usuario no autenticado');

    final activityId = databaseRef.child('activities').push().key!;
    final data = {
      ...activityData,
      'userId': userId,
      'createdAt': ServerValue.timestamp,
      'updatedAt': ServerValue.timestamp,
    };

    await setData('activities/$activityId', data);
    await logEvent('activity_saved', parameters: {
      'activity_type': activityData['type'] ?? 'unknown',
      'duration': activityData['duration'] ?? 0,
      'distance': activityData['distance'] ?? 0.0,
    });
  }

  /// Guarda la conquista de un territorio
  Future<void> saveTerritory(Map<String, dynamic> territoryData) async {
    final userId = currentUser?.uid;
    if (userId == null) throw Exception('Usuario no autenticado');

    final territoryId = territoryData['id'] as String;
    final data = {
      ...territoryData,
      'conqueredBy': userId,
      'conqueredAt': ServerValue.timestamp,
      'defendedUntil': ServerValue.timestamp + (24 * 60 * 60 * 1000), // 24 horas
    };

    await setData('territories/$territoryId', data);
    await logEvent('territory_conquered', parameters: {
      'territory_id': territoryId,
      'territory_type': territoryData['type'] ?? 'unknown',
      'points_earned': territoryData['points'] ?? 0,
    });
  }

  /// Obtiene los territorios conquistados por el usuario
  Future<List<Map<String, dynamic>>> getUserTerritories(String userId) async {
    try {
      final snapshot = await databaseRef
          .child('territories')
          .orderByChild('conqueredBy')
          .equalTo(userId)
          .get();

      if (snapshot.exists) {
        final territories = <Map<String, dynamic>>[];
        for (final child in snapshot.children) {
          final data = Map<String, dynamic>.from(child.value as Map);
          data['id'] = child.key;
          territories.add(data);
        }
        return territories;
      }
      return [];
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      return [];
    }
  }

  /// Obtiene el ranking de usuarios
  Future<List<Map<String, dynamic>>> getRanking({int limit = 100}) async {
    try {
      final snapshot = await databaseRef
          .child('users')
          .orderByChild('totalPoints')
          .limitToLast(limit)
          .get();

      if (snapshot.exists) {
        final users = <Map<String, dynamic>>[];
        for (final child in snapshot.children) {
          final data = Map<String, dynamic>.from(child.value as Map);
          data['id'] = child.key;
          users.add(data);
        }
        // Ordenar por puntos de mayor a menor
        users.sort((a, b) => (b['totalPoints'] ?? 0).compareTo(a['totalPoints'] ?? 0));
        return users;
      }
      return [];
    } catch (e) {
      await _crashlytics.recordError(e, null, fatal: false);
      return [];
    }
  }
}