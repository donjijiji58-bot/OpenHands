import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// Página de salud y métricas deportivas
class HealthPage extends ConsumerWidget {
  const HealthPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salud'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () {
              // TODO: Sincronizar con dispositivos wearables
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resumen diario
            _buildDailySummary(context),
            
            const SizedBox(height: 24),
            
            // Métricas principales
            _buildMainMetrics(context),
            
            const SizedBox(height: 24),
            
            // Gráfico de actividad semanal
            _buildWeeklyChart(context),
            
            const SizedBox(height: 24),
            
            // Consejos de salud
            _buildHealthTips(context),
            
            const SizedBox(height: 24),
            
            // Integración con dispositivos
            _buildDeviceIntegration(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDailySummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.cardDecoration.copyWith(
        gradient: AppColors.gradientSuccess,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resumen de Hoy',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.backgroundPrimary,
            ),
          ),
          
          const SizedBox(height: 16),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSummaryItem(
                icon: Icons.directions_run,
                value: '5.2',
                unit: 'km',
                label: 'Distancia',
              ),
              _buildSummaryItem(
                icon: Icons.local_fire_department,
                value: '420',
                unit: 'cal',
                label: 'Calorías',
              ),
              _buildSummaryItem(
                icon: Icons.timer,
                value: '45',
                unit: 'min',
                label: 'Activo',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String value,
    required String unit,
    required String label,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.backgroundPrimary,
          size: 24,
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.backgroundPrimary,
                ),
              ),
              TextSpan(
                text: ' $unit',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.backgroundPrimary.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.backgroundPrimary.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildMainMetrics(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Métricas Principales',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.1,
          children: [
            _buildMetricCard(
              title: 'Ritmo Cardíaco',
              value: '142',
              unit: 'bpm',
              subtitle: 'Promedio hoy',
              icon: Icons.favorite,
              color: AppColors.danger,
              progress: 0.7,
            ),
            _buildMetricCard(
              title: 'Pasos',
              value: '8,420',
              unit: '',
              subtitle: 'Meta: 10,000',
              icon: Icons.directions_walk,
              color: AppColors.primaryBlue,
              progress: 0.84,
            ),
            _buildMetricCard(
              title: 'Sueño',
              value: '7.5',
              unit: 'h',
              subtitle: 'Anoche',
              icon: Icons.bedtime,
              color: AppColors.hybrid,
              progress: 0.94,
            ),
            _buildMetricCard(
              title: 'Hidratación',
              value: '1.8',
              unit: 'L',
              subtitle: 'Meta: 2.5L',
              icon: Icons.water_drop,
              color: AppColors.cycling,
              progress: 0.72,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String unit,
    required String subtitle,
    required IconData icon,
    required Color color,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          
          const Spacer(),
          
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                if (unit.isNotEmpty)
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          
          const SizedBox(height: 4),
          
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          
          const SizedBox(height: 8),
          
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.neutralGray,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChart(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Actividad Semanal',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 20),
          
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return Text(
                            days[value.toInt()],
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 3.2),
                      FlSpot(1, 4.1),
                      FlSpot(2, 2.8),
                      FlSpot(3, 5.5),
                      FlSpot(4, 3.9),
                      FlSpot(5, 6.2),
                      FlSpot(6, 4.7),
                    ],
                    isCurved: true,
                    color: AppColors.primaryBlue,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primaryBlue.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Distancia diaria (km)',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthTips(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Consejos de Salud',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return _buildHealthTipItem(context, index);
          },
        ),
      ],
    );
  }

  Widget _buildHealthTipItem(BuildContext context, int index) {
    final tips = [
      {
        'title': 'Hidratación',
        'description': 'Bebe agua antes, durante y después del ejercicio',
        'icon': Icons.water_drop,
        'color': AppColors.cycling,
      },
      {
        'title': 'Descanso',
        'description': 'Duerme 7-9 horas para una recuperación óptima',
        'icon': Icons.bedtime,
        'color': AppColors.hybrid,
      },
      {
        'title': 'Calentamiento',
        'description': 'Dedica 10 minutos a calentar antes de correr',
        'icon': Icons.self_improvement,
        'color': AppColors.warning,
      },
    ];

    final tip = tips[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (tip['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              tip['icon'] as IconData,
              color: tip['color'] as Color,
              size: 20,
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tip['title'] as String,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip['description'] as String,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceIntegration(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dispositivos Conectados',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _buildDeviceItem(context, index);
          },
        ),
      ],
    );
  }

  Widget _buildDeviceItem(BuildContext context, int index) {
    final devices = [
      {
        'name': 'Apple Watch',
        'status': 'Conectado',
        'lastSync': 'Hace 5 min',
        'icon': Icons.watch,
        'connected': true,
      },
      {
        'name': 'Strava',
        'status': 'Conectado',
        'lastSync': 'Hace 1 hora',
        'icon': Icons.directions_run,
        'connected': true,
      },
      {
        'name': 'Garmin Connect',
        'status': 'Desconectado',
        'lastSync': 'Nunca',
        'icon': Icons.gps_fixed,
        'connected': false,
      },
      {
        'name': 'Google Fit',
        'status': 'Conectado',
        'lastSync': 'Hace 30 min',
        'icon': Icons.fitness_center,
        'connected': true,
      },
    ];

    final device = devices[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Row(
        children: [
          Icon(
            device['icon'] as IconData,
            color: (device['connected'] as bool) 
                ? AppColors.success 
                : AppColors.textSecondary,
            size: 24,
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device['name'] as String,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: (device['connected'] as bool) 
                            ? AppColors.success 
                            : AppColors.textSecondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      device['status'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: (device['connected'] as bool) 
                            ? AppColors.success 
                            : AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '• ${device['lastSync']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          Switch(
            value: device['connected'] as bool,
            onChanged: (value) {
              // TODO: Conectar/desconectar dispositivo
            },
          ),
        ],
      ),
    );
  }
}