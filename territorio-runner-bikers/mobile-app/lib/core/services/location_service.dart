import 'dart:async';
import 'dart:math';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

/// Servicio para manejar la geolocalización y seguimiento de ubicación
class LocationService {
  static LocationService? _instance;
  static LocationService get instance => _instance ??= LocationService._();
  
  LocationService._();

  StreamSubscription<Position>? _positionStreamSubscription;
  final StreamController<Position> _positionController = StreamController<Position>.broadcast();
  
  Position? _lastKnownPosition;
  bool _isTracking = false;

  // Getters
  Stream<Position> get positionStream => _positionController.stream;
  Position? get lastKnownPosition => _lastKnownPosition;
  bool get isTracking => _isTracking;

  /// Inicializa el servicio de ubicación
  static Future<void> initialize() async {
    try {
      final service = LocationService.instance;
      await service._checkPermissions();
      await service._getCurrentLocation();
      print('✅ Servicio de ubicación inicializado');
    } catch (e) {
      print('❌ Error inicializando servicio de ubicación: $e');
    }
  }

  /// Verifica y solicita permisos de ubicación
  Future<bool> _checkPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Verificar si el servicio de ubicación está habilitado
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Los servicios de ubicación están deshabilitados');
    }

    // Verificar permisos
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Permisos de ubicación denegados');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Permisos de ubicación denegados permanentemente');
    }

    return true;
  }

  /// Obtiene la ubicación actual
  Future<Position> _getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
      
      _lastKnownPosition = position;
      return position;
    } catch (e) {
      // Si no se puede obtener la ubicación actual, usar la última conocida
      if (_lastKnownPosition != null) {
        return _lastKnownPosition!;
      }
      rethrow;
    }
  }

  /// Inicia el seguimiento de ubicación en tiempo real
  Future<void> startTracking({
    LocationAccuracy accuracy = LocationAccuracy.high,
    int distanceFilter = 5, // metros
    Duration timeInterval = const Duration(seconds: 5),
  }) async {
    if (_isTracking) return;

    await _checkPermissions();

    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 5,
    );

    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      (Position position) {
        _lastKnownPosition = position;
        _positionController.add(position);
      },
      onError: (error) {
        print('❌ Error en seguimiento de ubicación: $error');
        _positionController.addError(error);
      },
    );

    _isTracking = true;
    print('✅ Seguimiento de ubicación iniciado');
  }

  /// Detiene el seguimiento de ubicación
  void stopTracking() {
    _positionStreamSubscription?.cancel();
    _positionStreamSubscription = null;
    _isTracking = false;
    print('⏹️ Seguimiento de ubicación detenido');
  }

  /// Obtiene la dirección de una coordenada
  Future<String> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
      
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return '${place.street}, ${place.locality}, ${place.administrativeArea}';
      }
      
      return 'Ubicación desconocida';
    } catch (e) {
      print('❌ Error obteniendo dirección: $e');
      return 'Error obteniendo dirección';
    }
  }

  /// Obtiene coordenadas de una dirección
  Future<Position?> getCoordinatesFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      
      if (locations.isNotEmpty) {
        Location location = locations[0];
        return Position(
          latitude: location.latitude,
          longitude: location.longitude,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        );
      }
      
      return null;
    } catch (e) {
      print('❌ Error obteniendo coordenadas: $e');
      return null;
    }
  }

  /// Calcula la distancia entre dos puntos en metros
  double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }

  /// Calcula la distancia total de una ruta
  double calculateRouteDistance(List<Position> route) {
    if (route.length < 2) return 0.0;

    double totalDistance = 0.0;
    for (int i = 1; i < route.length; i++) {
      totalDistance += calculateDistance(
        route[i - 1].latitude,
        route[i - 1].longitude,
        route[i].latitude,
        route[i].longitude,
      );
    }

    return totalDistance;
  }

  /// Verifica si un punto está dentro de un polígono (para geofencing)
  bool isPointInPolygon(Position point, List<Position> polygon) {
    if (polygon.length < 3) return false;

    bool inside = false;
    int j = polygon.length - 1;

    for (int i = 0; i < polygon.length; i++) {
      double xi = polygon[i].latitude;
      double yi = polygon[i].longitude;
      double xj = polygon[j].latitude;
      double yj = polygon[j].longitude;

      if (((yi > point.longitude) != (yj > point.longitude)) &&
          (point.latitude < (xj - xi) * (point.longitude - yi) / (yj - yi) + xi)) {
        inside = !inside;
      }
      j = i;
    }

    return inside;
  }

  /// Verifica si un punto está dentro de un radio específico
  bool isPointInRadius(
    Position center,
    Position point,
    double radiusInMeters,
  ) {
    double distance = calculateDistance(
      center.latitude,
      center.longitude,
      point.latitude,
      point.longitude,
    );
    
    return distance <= radiusInMeters;
  }

  /// Obtiene el bearing (dirección) entre dos puntos
  double getBearing(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.bearingBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }

  /// Calcula la velocidad promedio en km/h
  double calculateAverageSpeed(List<Position> route, Duration totalTime) {
    if (route.length < 2 || totalTime.inSeconds == 0) return 0.0;

    double totalDistance = calculateRouteDistance(route);
    double distanceInKm = totalDistance / 1000;
    double timeInHours = totalTime.inSeconds / 3600;

    return distanceInKm / timeInHours;
  }

  /// Simplifica una ruta eliminando puntos redundantes (algoritmo Douglas-Peucker)
  List<Position> simplifyRoute(List<Position> route, double tolerance) {
    if (route.length <= 2) return route;

    return _douglasPeucker(route, tolerance);
  }

  List<Position> _douglasPeucker(List<Position> points, double tolerance) {
    if (points.length <= 2) return points;

    // Encontrar el punto con la mayor distancia perpendicular
    double maxDistance = 0;
    int maxIndex = 0;

    for (int i = 1; i < points.length - 1; i++) {
      double distance = _perpendicularDistance(
        points[i],
        points.first,
        points.last,
      );

      if (distance > maxDistance) {
        maxDistance = distance;
        maxIndex = i;
      }
    }

    // Si la distancia máxima es mayor que la tolerancia, dividir recursivamente
    if (maxDistance > tolerance) {
      List<Position> firstHalf = _douglasPeucker(
        points.sublist(0, maxIndex + 1),
        tolerance,
      );
      List<Position> secondHalf = _douglasPeucker(
        points.sublist(maxIndex),
        tolerance,
      );

      return [...firstHalf.sublist(0, firstHalf.length - 1), ...secondHalf];
    } else {
      return [points.first, points.last];
    }
  }

  double _perpendicularDistance(Position point, Position lineStart, Position lineEnd) {
    // Implementación simplificada de distancia perpendicular
    double A = point.latitude - lineStart.latitude;
    double B = point.longitude - lineStart.longitude;
    double C = lineEnd.latitude - lineStart.latitude;
    double D = lineEnd.longitude - lineStart.longitude;

    double dot = A * C + B * D;
    double lenSq = C * C + D * D;
    
    if (lenSq == 0) {
      return sqrt(A * A + B * B);
    }

    double param = dot / lenSq;

    double xx, yy;

    if (param < 0) {
      xx = lineStart.latitude;
      yy = lineStart.longitude;
    } else if (param > 1) {
      xx = lineEnd.latitude;
      yy = lineEnd.longitude;
    } else {
      xx = lineStart.latitude + param * C;
      yy = lineStart.longitude + param * D;
    }

    double dx = point.latitude - xx;
    double dy = point.longitude - yy;
    
    return sqrt(dx * dx + dy * dy);
  }

  /// Obtiene puntos de interés cercanos (simulado)
  Future<List<PointOfInterest>> getNearbyPOIs(Position position, double radiusInMeters) async {
    // TODO: Implementar integración con API de lugares
    // Por ahora, devolver datos simulados para las Islas Canarias
    
    List<PointOfInterest> pois = [];
    
    // Verificar si estamos en Canarias (aproximadamente)
    if (position.latitude >= 27.0 && position.latitude <= 29.5 &&
        position.longitude >= -18.5 && position.longitude <= -13.0) {
      
      // Agregar algunos POIs famosos de Canarias
      pois.addAll([
        PointOfInterest(
          id: 'teide',
          name: 'Teide',
          type: POIType.mountain,
          latitude: 28.2722,
          longitude: -16.6431,
          description: 'Pico más alto de España',
          points: 100,
        ),
        PointOfInterest(
          id: 'roque_nublo',
          name: 'Roque Nublo',
          type: POIType.landmark,
          latitude: 27.9686,
          longitude: -15.6189,
          description: 'Símbolo natural de Gran Canaria',
          points: 75,
        ),
        PointOfInterest(
          id: 'dunas_maspalomas',
          name: 'Dunas de Maspalomas',
          type: POIType.beach,
          latitude: 27.7444,
          longitude: -15.5858,
          description: 'Reserva natural especial',
          points: 50,
        ),
      ]);
    }
    
    // Filtrar POIs dentro del radio especificado
    return pois.where((poi) {
      double distance = calculateDistance(
        position.latitude,
        position.longitude,
        poi.latitude,
        poi.longitude,
      );
      return distance <= radiusInMeters;
    }).toList();
  }

  /// Libera recursos
  void dispose() {
    stopTracking();
    _positionController.close();
  }
}

/// Tipos de puntos de interés
enum POIType {
  mountain,
  beach,
  park,
  landmark,
  restaurant,
  hotel,
  viewpoint,
  trail,
}

/// Punto de interés
class PointOfInterest {
  final String id;
  final String name;
  final POIType type;
  final double latitude;
  final double longitude;
  final String description;
  final int points;

  const PointOfInterest({
    required this.id,
    required this.name,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.points,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.toString(),
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'points': points,
    };
  }

  factory PointOfInterest.fromJson(Map<String, dynamic> json) {
    return PointOfInterest(
      id: json['id'],
      name: json['name'],
      type: POIType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => POIType.landmark,
      ),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      description: json['description'],
      points: json['points'],
    );
  }
}