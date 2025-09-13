import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ========================================
// PROVIDERS DE CONFIGURACIÓN
// ========================================

/// Provider para el tema de la aplicación
final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});

/// Notifier para manejar el estado del tema
class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(false) {
    _loadTheme();
  }

  /// Carga el tema guardado en SharedPreferences
  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('isDarkMode') ?? false;
  }

  /// Cambia el tema y lo guarda en SharedPreferences
  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    state = !state;
    await prefs.setBool('isDarkMode', state);
  }
}

// ========================================
// PROVIDERS DE USUARIO
// ========================================

/// Provider para el estado de autenticación
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

/// Estados de autenticación
enum AuthStatus { initial, loading, authenticated, unauthenticated }

/// Estado de autenticación
class AuthState {
  final AuthStatus status;
  final String? userId;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String? error;

  const AuthState({
    this.status = AuthStatus.initial,
    this.userId,
    this.email,
    this.displayName,
    this.photoUrl,
    this.error,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? userId,
    String? email,
    String? displayName,
    String? photoUrl,
    String? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      userId: userId ?? this.userId,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      error: error ?? this.error,
    );
  }

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
}

/// Notifier para manejar el estado de autenticación
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState()) {
    _checkAuthStatus();
  }

  /// Verifica el estado de autenticación actual
  Future<void> _checkAuthStatus() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // TODO: Implementar verificación con Firebase Auth
      await Future.delayed(const Duration(seconds: 1));
      
      // Por ahora, simular usuario no autenticado
      state = state.copyWith(status: AuthStatus.unauthenticated);
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: e.toString(),
      );
    }
  }

  /// Iniciar sesión
  Future<void> signIn(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // TODO: Implementar inicio de sesión con Firebase Auth
      await Future.delayed(const Duration(seconds: 2));
      
      state = state.copyWith(
        status: AuthStatus.authenticated,
        userId: 'user123',
        email: email,
        displayName: 'Usuario TRB',
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: e.toString(),
      );
    }
  }

  /// Registrarse
  Future<void> signUp(String email, String password, String displayName) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // TODO: Implementar registro con Firebase Auth
      await Future.delayed(const Duration(seconds: 2));
      
      state = state.copyWith(
        status: AuthStatus.authenticated,
        userId: 'user123',
        email: email,
        displayName: displayName,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: e.toString(),
      );
    }
  }

  /// Cerrar sesión
  Future<void> signOut() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // TODO: Implementar cierre de sesión con Firebase Auth
      await Future.delayed(const Duration(seconds: 1));
      
      state = const AuthState(status: AuthStatus.unauthenticated);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

// ========================================
// PROVIDERS DE UBICACIÓN
// ========================================

/// Provider para el estado de ubicación
final locationProvider = StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  return LocationNotifier();
});

/// Estado de ubicación
class LocationState {
  final double? latitude;
  final double? longitude;
  final double? accuracy;
  final bool isTracking;
  final String? error;

  const LocationState({
    this.latitude,
    this.longitude,
    this.accuracy,
    this.isTracking = false,
    this.error,
  });

  LocationState copyWith({
    double? latitude,
    double? longitude,
    double? accuracy,
    bool? isTracking,
    String? error,
  }) {
    return LocationState(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy ?? this.accuracy,
      isTracking: isTracking ?? this.isTracking,
      error: error ?? this.error,
    );
  }

  bool get hasLocation => latitude != null && longitude != null;
}

/// Notifier para manejar el estado de ubicación
class LocationNotifier extends StateNotifier<LocationState> {
  LocationNotifier() : super(const LocationState());

  /// Iniciar seguimiento de ubicación
  Future<void> startTracking() async {
    state = state.copyWith(isTracking: true);
    
    try {
      // TODO: Implementar seguimiento de ubicación real
      await Future.delayed(const Duration(seconds: 1));
      
      // Coordenadas de ejemplo (Las Palmas de Gran Canaria)
      state = state.copyWith(
        latitude: 28.1248,
        longitude: -15.4300,
        accuracy: 10.0,
        isTracking: true,
      );
    } catch (e) {
      state = state.copyWith(
        isTracking: false,
        error: e.toString(),
      );
    }
  }

  /// Detener seguimiento de ubicación
  void stopTracking() {
    state = state.copyWith(isTracking: false);
  }

  /// Actualizar ubicación
  void updateLocation(double latitude, double longitude, double accuracy) {
    state = state.copyWith(
      latitude: latitude,
      longitude: longitude,
      accuracy: accuracy,
    );
  }
}

// ========================================
// PROVIDERS DE ACTIVIDAD
// ========================================

/// Provider para el estado de actividad deportiva
final activityProvider = StateNotifierProvider<ActivityNotifier, ActivityState>((ref) {
  return ActivityNotifier();
});

/// Tipos de actividad deportiva
enum ActivityType { running, cycling, hybrid }

/// Estados de actividad
enum ActivityStatus { idle, active, paused, completed }

/// Estado de actividad deportiva
class ActivityState {
  final ActivityType type;
  final ActivityStatus status;
  final Duration duration;
  final double distance;
  final double calories;
  final int heartRate;
  final List<LocationPoint> route;
  final DateTime? startTime;
  final String? error;

  const ActivityState({
    this.type = ActivityType.running,
    this.status = ActivityStatus.idle,
    this.duration = Duration.zero,
    this.distance = 0.0,
    this.calories = 0.0,
    this.heartRate = 0,
    this.route = const [],
    this.startTime,
    this.error,
  });

  ActivityState copyWith({
    ActivityType? type,
    ActivityStatus? status,
    Duration? duration,
    double? distance,
    double? calories,
    int? heartRate,
    List<LocationPoint>? route,
    DateTime? startTime,
    String? error,
  }) {
    return ActivityState(
      type: type ?? this.type,
      status: status ?? this.status,
      duration: duration ?? this.duration,
      distance: distance ?? this.distance,
      calories: calories ?? this.calories,
      heartRate: heartRate ?? this.heartRate,
      route: route ?? this.route,
      startTime: startTime ?? this.startTime,
      error: error ?? this.error,
    );
  }

  bool get isActive => status == ActivityStatus.active;
  bool get isPaused => status == ActivityStatus.paused;
  bool get isIdle => status == ActivityStatus.idle;
}

/// Punto de ubicación para la ruta
class LocationPoint {
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final double? elevation;

  const LocationPoint({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.elevation,
  });
}

/// Notifier para manejar el estado de actividad
class ActivityNotifier extends StateNotifier<ActivityState> {
  ActivityNotifier() : super(const ActivityState());

  /// Iniciar actividad
  void startActivity(ActivityType type) {
    state = state.copyWith(
      type: type,
      status: ActivityStatus.active,
      startTime: DateTime.now(),
      duration: Duration.zero,
      distance: 0.0,
      calories: 0.0,
      route: [],
    );
  }

  /// Pausar actividad
  void pauseActivity() {
    if (state.isActive) {
      state = state.copyWith(status: ActivityStatus.paused);
    }
  }

  /// Reanudar actividad
  void resumeActivity() {
    if (state.isPaused) {
      state = state.copyWith(status: ActivityStatus.active);
    }
  }

  /// Detener actividad
  void stopActivity() {
    state = state.copyWith(status: ActivityStatus.completed);
  }

  /// Reiniciar actividad
  void resetActivity() {
    state = const ActivityState();
  }

  /// Actualizar métricas de actividad
  void updateMetrics({
    Duration? duration,
    double? distance,
    double? calories,
    int? heartRate,
  }) {
    state = state.copyWith(
      duration: duration ?? state.duration,
      distance: distance ?? state.distance,
      calories: calories ?? state.calories,
      heartRate: heartRate ?? state.heartRate,
    );
  }

  /// Agregar punto a la ruta
  void addRoutePoint(double latitude, double longitude, {double? elevation}) {
    final point = LocationPoint(
      latitude: latitude,
      longitude: longitude,
      timestamp: DateTime.now(),
      elevation: elevation,
    );
    
    final updatedRoute = [...state.route, point];
    state = state.copyWith(route: updatedRoute);
  }
}

// ========================================
// PROVIDERS DE NAVEGACIÓN
// ========================================

/// Provider para el índice de navegación actual
final navigationProvider = StateProvider<int>((ref) => 0);

/// Índices de navegación
class NavigationIndex {
  static const int map = 0;
  static const int profile = 1;
  static const int rankings = 2;
  static const int social = 3;
  static const int health = 4;
}