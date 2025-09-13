import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../shared/providers/app_providers.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Página principal del mapa con territorios y seguimiento GPS
class MapPage extends ConsumerStatefulWidget {
  const MapPage({super.key});

  @override
  ConsumerState<MapPage> createState() => _MapPageState();
}

class _MapPageState extends ConsumerState<MapPage> {
  GoogleMapController? _mapController;
  
  // Ubicación inicial (Las Palmas de Gran Canaria)
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(28.1248, -15.4300),
    zoom: 14.0,
  );

  Set<Marker> _markers = {};
  Set<Polygon> _polygons = {};
  Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _initializeMap();
  }

  void _initializeMap() {
    // Inicializar marcadores y territorios de ejemplo
    _loadTerritories();
    _loadPOIs();
  }

  void _loadTerritories() {
    // Territorios de ejemplo en Las Palmas
    _polygons = {
      // Territorio conquistado (Vegueta)
      Polygon(
        polygonId: const PolygonId('vegueta'),
        points: const [
          LatLng(28.1000, -15.4200),
          LatLng(28.1050, -15.4200),
          LatLng(28.1050, -15.4150),
          LatLng(28.1000, -15.4150),
        ],
        fillColor: AppColors.conqueredTerritory,
        strokeColor: AppColors.primaryBlue,
        strokeWidth: 2,
      ),
      
      // Territorio en disputa (Triana)
      Polygon(
        polygonId: const PolygonId('triana'),
        points: const [
          LatLng(28.1100, -15.4250),
          LatLng(28.1150, -15.4250),
          LatLng(28.1150, -15.4200),
          LatLng(28.1100, -15.4200),
        ],
        fillColor: AppColors.disputedTerritory,
        strokeColor: AppColors.primaryYellow,
        strokeWidth: 2,
      ),
      
      // Territorio libre (Mesa y López)
      Polygon(
        polygonId: const PolygonId('mesa_lopez'),
        points: const [
          LatLng(28.1200, -15.4300),
          LatLng(28.1250, -15.4300),
          LatLng(28.1250, -15.4250),
          LatLng(28.1200, -15.4250),
        ],
        fillColor: AppColors.freeTerritory,
        strokeColor: AppColors.borderGray,
        strokeWidth: 1,
      ),
    };
  }

  void _loadPOIs() {
    // Puntos de interés importantes
    _markers = {
      const Marker(
        markerId: MarkerId('catedral'),
        position: LatLng(28.1009, -15.4146),
        infoWindow: InfoWindow(
          title: 'Catedral de Canarias',
          snippet: 'Punto histórico - 50 puntos extra',
        ),
      ),
      const Marker(
        markerId: MarkerId('parque_doramas'),
        position: LatLng(28.1234, -15.4321),
        infoWindow: InfoWindow(
          title: 'Parque Doramas',
          snippet: 'Zona verde - Ideal para running',
        ),
      ),
      const Marker(
        markerId: MarkerId('playa_canteras'),
        position: LatLng(28.1456, -15.4567),
        infoWindow: InfoWindow(
          title: 'Playa de Las Canteras',
          snippet: 'Ruta costera - 75 puntos extra',
        ),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final locationState = ref.watch(locationProvider);
    final activityState = ref.watch(activityProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa TRB'),
        actions: [
          // Botón de ubicación actual
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: _goToCurrentLocation,
          ),
          
          // Botón de configuración de mapa
          IconButton(
            icon: const Icon(Icons.layers),
            onPressed: _showMapOptions,
          ),
        ],
      ),
      
      body: Stack(
        children: [
          // Mapa principal
          GoogleMap(
            initialCameraPosition: _initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
            },
            markers: _markers,
            polygons: _polygons,
            polylines: _polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            compassEnabled: true,
            mapToolbarEnabled: false,
            zoomControlsEnabled: false,
            onTap: _onMapTapped,
          ),
          
          // Panel de información superior
          if (activityState.isActive) _buildActivityPanel(activityState),
          
          // Panel de territorios cercanos
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: _buildNearbyTerritoriesPanel(),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityPanel(ActivityState activityState) {
    return Positioned(
      top: 16,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.backgroundPrimary,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.mediumShadow,
        ),
        child: Column(
          children: [
            // Tipo de actividad
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.getActivityColor(activityState.type.toString()),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getActivityIcon(activityState.type),
                    color: AppColors.backgroundPrimary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getActivityLabel(activityState.type),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        activityState.isPaused ? 'Pausado' : 'En curso',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: activityState.isPaused ? AppColors.warning : AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ),
                // Estado de la actividad
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: activityState.isPaused ? AppColors.warning : AppColors.success,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Métricas en tiempo real
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildMetricItem(
                  icon: Icons.timer,
                  label: 'Tiempo',
                  value: _formatDuration(activityState.duration),
                ),
                _buildMetricItem(
                  icon: Icons.straighten,
                  label: 'Distancia',
                  value: _formatDistance(activityState.distance),
                ),
                _buildMetricItem(
                  icon: Icons.speed,
                  label: 'Ritmo',
                  value: '5:30/km', // TODO: Calcular ritmo real
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primaryBlue,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryBlue,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildNearbyTerritoriesPanel() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.backgroundPrimary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.mediumShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: AppColors.primaryBlue,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Territorios Cercanos',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    // TODO: Mostrar lista completa de territorios
                  },
                  child: const Text('Ver todos'),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 3,
              itemBuilder: (context, index) {
                return _buildTerritoryCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTerritoryCard(int index) {
    final territories = [
      {
        'name': 'Vegueta',
        'status': 'Conquistado',
        'points': 150,
        'color': AppColors.conqueredTerritory,
        'icon': Icons.shield,
      },
      {
        'name': 'Triana',
        'status': 'En disputa',
        'points': 200,
        'color': AppColors.disputedTerritory,
        'icon': Icons.warning,
      },
      {
        'name': 'Mesa y López',
        'status': 'Libre',
        'points': 100,
        'color': AppColors.freeTerritory,
        'icon': Icons.flag,
      },
    ];

    final territory = territories[index];

    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12, bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: (territory['color'] as Color).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: (territory['color'] as Color).withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                territory['icon'] as IconData,
                color: territory['color'] as Color,
                size: 16,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  territory['name'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            territory['status'] as String,
            style: TextStyle(
              fontSize: 10,
              color: territory['color'] as Color,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            '${territory['points']} pts',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }

  void _onMapTapped(LatLng position) {
    // TODO: Manejar tap en el mapa para mostrar información del territorio
    print('Tapped at: ${position.latitude}, ${position.longitude}');
  }

  void _goToCurrentLocation() async {
    final locationState = ref.read(locationProvider);
    if (locationState.hasLocation && _mapController != null) {
      await _mapController!.animateCamera(
        CameraUpdate.newLatLng(
          LatLng(locationState.latitude!, locationState.longitude!),
        ),
      );
    } else {
      // Solicitar ubicación si no está disponible
      ref.read(locationProvider.notifier).startTracking();
    }
  }

  void _showMapOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Opciones del Mapa',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.map),
              title: const Text('Tipo de mapa'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Cambiar tipo de mapa
              },
            ),
            ListTile(
              leading: const Icon(Icons.layers),
              title: const Text('Capas'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Mostrar/ocultar capas
              },
            ),
            ListTile(
              leading: const Icon(Icons.filter_list),
              title: const Text('Filtros'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Filtrar territorios
              },
            ),
          ],
        ),
      ),
    );
  }

  IconData _getActivityIcon(ActivityType type) {
    switch (type) {
      case ActivityType.running:
        return Icons.directions_run;
      case ActivityType.cycling:
        return Icons.directions_bike;
      case ActivityType.hybrid:
        return Icons.fitness_center;
    }
  }

  String _getActivityLabel(ActivityType type) {
    switch (type) {
      case ActivityType.running:
        return 'Running';
      case ActivityType.cycling:
        return 'Cycling';
      case ActivityType.hybrid:
        return 'Híbrido';
    }
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}:${seconds.toString().padLeft(2, '0')}';
    }
  }

  String _formatDistance(double distance) {
    if (distance >= 1000) {
      return '${(distance / 1000).toStringAsFixed(1)} km';
    } else {
      return '${distance.toInt()} m';
    }
  }
}