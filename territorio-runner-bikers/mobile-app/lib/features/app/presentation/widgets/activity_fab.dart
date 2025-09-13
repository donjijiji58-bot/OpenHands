import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/providers/app_providers.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Botón flotante para controlar actividades deportivas
class ActivityFAB extends ConsumerWidget {
  final bool isActive;
  final bool isPaused;
  final ActivityType activityType;

  const ActivityFAB({
    super.key,
    required this.isActive,
    required this.isPaused,
    required this.activityType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: isActive
          ? _buildActiveActivityFAB(context, ref)
          : _buildStartActivityFAB(context, ref),
    );
  }

  /// FAB cuando hay una actividad activa
  Widget _buildActiveActivityFAB(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: AppTheme.fabShadow,
      ),
      child: FloatingActionButton.large(
        onPressed: () => _showActivityControlDialog(context, ref),
        backgroundColor: isPaused ? AppColors.warning : AppColors.danger,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Icon(
            isPaused ? Icons.play_arrow : Icons.pause,
            key: ValueKey(isPaused),
            size: 32,
            color: AppColors.backgroundPrimary,
          ),
        ),
      ),
    );
  }

  /// FAB para iniciar nueva actividad
  Widget _buildStartActivityFAB(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: AppTheme.fabShadow,
      ),
      child: FloatingActionButton.large(
        onPressed: () => _showStartActivityDialog(context, ref),
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(
          Icons.play_arrow,
          size: 32,
          color: AppColors.backgroundPrimary,
        ),
      ),
    );
  }

  /// Muestra diálogo para iniciar nueva actividad
  void _showStartActivityDialog(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StartActivityBottomSheet(),
    );
  }

  /// Muestra diálogo para controlar actividad activa
  void _showActivityControlDialog(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => ActivityControlBottomSheet(
        isActive: isActive,
        isPaused: isPaused,
        activityType: activityType,
      ),
    );
  }
}

/// Bottom sheet para iniciar nueva actividad
class StartActivityBottomSheet extends ConsumerWidget {
  const StartActivityBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle del bottom sheet
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderGray,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Título
          Text(
            'Iniciar Actividad',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 8),
          
          Text(
            'Selecciona el tipo de actividad que vas a realizar',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 32),
          
          // Opciones de actividad
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildActivityOption(
                context: context,
                ref: ref,
                type: ActivityType.running,
                icon: Icons.directions_run,
                label: 'Running',
                color: AppColors.running,
              ),
              _buildActivityOption(
                context: context,
                ref: ref,
                type: ActivityType.cycling,
                icon: Icons.directions_bike,
                label: 'Cycling',
                color: AppColors.cycling,
              ),
              _buildActivityOption(
                context: context,
                ref: ref,
                type: ActivityType.hybrid,
                icon: Icons.fitness_center,
                label: 'Híbrido',
                color: AppColors.hybrid,
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Botón cancelar
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
          ),
          
          // Espacio para el área segura
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }

  Widget _buildActivityOption({
    required BuildContext context,
    required WidgetRef ref,
    required ActivityType type,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        ref.read(activityProvider.notifier).startActivity(type);
        
        // Cambiar a la pestaña del mapa
        ref.read(navigationProvider.notifier).state = NavigationIndex.map;
      },
      child: Container(
        width: 80,
        height: 100,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: AppColors.backgroundPrimary,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bottom sheet para controlar actividad activa
class ActivityControlBottomSheet extends ConsumerWidget {
  final bool isActive;
  final bool isPaused;
  final ActivityType activityType;

  const ActivityControlBottomSheet({
    super.key,
    required this.isActive,
    required this.isPaused,
    required this.activityType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activityState = ref.watch(activityProvider);
    
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle del bottom sheet
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderGray,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Título con tipo de actividad
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getActivityIcon(activityType),
                color: AppColors.getActivityColor(activityType.toString()),
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                _getActivityLabel(activityType),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          Text(
            isPaused ? 'Actividad pausada' : 'Actividad en curso',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isPaused ? AppColors.warning : AppColors.success,
              fontWeight: FontWeight.w500,
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Métricas actuales
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMetric(
                context: context,
                label: 'Tiempo',
                value: _formatDuration(activityState.duration),
                icon: Icons.timer,
              ),
              _buildMetric(
                context: context,
                label: 'Distancia',
                value: _formatDistance(activityState.distance),
                icon: Icons.straighten,
              ),
              _buildMetric(
                context: context,
                label: 'Calorías',
                value: '${activityState.calories.toInt()}',
                icon: Icons.local_fire_department,
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Botones de control
          Row(
            children: [
              // Pausar/Reanudar
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (isPaused) {
                      ref.read(activityProvider.notifier).resumeActivity();
                    } else {
                      ref.read(activityProvider.notifier).pauseActivity();
                    }
                    Navigator.pop(context);
                  },
                  icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),
                  label: Text(isPaused ? 'Reanudar' : 'Pausar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isPaused ? AppColors.success : AppColors.warning,
                  ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Detener
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _showStopActivityDialog(context, ref);
                  },
                  icon: const Icon(Icons.stop),
                  label: const Text('Detener'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: const BorderSide(color: AppColors.danger),
                  ),
                ),
              ),
            ],
          ),
          
          // Espacio para el área segura
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }

  Widget _buildMetric({
    required BuildContext context,
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primaryBlue,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryBlue,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  void _showStopActivityDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Detener Actividad'),
        content: const Text(
          '¿Estás seguro de que quieres detener la actividad actual? '
          'Se guardará automáticamente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(activityProvider.notifier).stopActivity();
              
              // TODO: Mostrar resumen de actividad
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
            ),
            child: const Text('Detener'),
          ),
        ],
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