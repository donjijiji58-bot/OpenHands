import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/providers/app_providers.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../map/presentation/pages/map_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../social/presentation/pages/rankings_page.dart';
import '../../../social/presentation/pages/social_page.dart';
import '../../../health/presentation/pages/health_page.dart';
import '../widgets/activity_fab.dart';

/// Navegación principal de la aplicación con 5 pestañas
class MainNavigation extends ConsumerWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);
    final activityState = ref.watch(activityProvider);

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: const [
          MapPage(),           // 0 - Mapa
          ProfilePage(),       // 1 - Perfil
          RankingsPage(),      // 2 - Rankings
          SocialPage(),        // 3 - Social
          HealthPage(),        // 4 - Salud
        ],
      ),
      
      // Botón flotante para iniciar/detener actividad
      floatingActionButton: ActivityFAB(
        isActive: activityState.isActive,
        isPaused: activityState.isPaused,
        activityType: activityState.type,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      
      // Barra de navegación inferior
      bottomNavigationBar: _buildBottomNavigationBar(context, ref, currentIndex),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context, WidgetRef ref, int currentIndex) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundPrimary,
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: AppColors.backgroundPrimary,
        elevation: 0,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Mapa
              _buildNavItem(
                context: context,
                ref: ref,
                index: 0,
                icon: Icons.map_outlined,
                activeIcon: Icons.map,
                label: 'Mapa',
                isActive: currentIndex == 0,
              ),
              
              // Perfil
              _buildNavItem(
                context: context,
                ref: ref,
                index: 1,
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Perfil',
                isActive: currentIndex == 1,
              ),
              
              // Espacio para el FAB
              const SizedBox(width: 40),
              
              // Rankings
              _buildNavItem(
                context: context,
                ref: ref,
                index: 2,
                icon: Icons.leaderboard_outlined,
                activeIcon: Icons.leaderboard,
                label: 'Rankings',
                isActive: currentIndex == 2,
              ),
              
              // Social
              _buildNavItem(
                context: context,
                ref: ref,
                index: 3,
                icon: Icons.people_outline,
                activeIcon: Icons.people,
                label: 'Social',
                isActive: currentIndex == 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required WidgetRef ref,
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isActive,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () => ref.read(navigationProvider.notifier).state = index,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  isActive ? activeIcon : icon,
                  key: ValueKey(isActive),
                  color: isActive ? AppColors.primaryBlue : AppColors.textTertiary,
                  size: 24,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive ? AppColors.primaryBlue : AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Drawer lateral para configuraciones adicionales
class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final themeNotifier = ref.read(themeProvider.notifier);
    final isDarkMode = ref.watch(themeProvider);

    return Drawer(
      child: Column(
        children: [
          // Header del drawer
          Container(
            height: 200,
            decoration: const BoxDecoration(
              gradient: AppColors.gradientPrimary,
            ),
            child: DrawerHeader(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar del usuario
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.backgroundPrimary,
                    child: Text(
                      authState.displayName?.substring(0, 1).toUpperCase() ?? 'U',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Nombre del usuario
                  Text(
                    authState.displayName ?? 'Usuario TRB',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.backgroundPrimary,
                    ),
                  ),
                  
                  // Email del usuario
                  Text(
                    authState.email ?? '',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.backgroundPrimary.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Opciones del drawer
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Configuración'),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navegar a configuración
                  },
                ),
                
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('Ayuda'),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navegar a ayuda
                  },
                ),
                
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('Acerca de'),
                  onTap: () {
                    Navigator.pop(context);
                    _showAboutDialog(context);
                  },
                ),
                
                const Divider(),
                
                SwitchListTile(
                  secondary: Icon(
                    isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  ),
                  title: const Text('Modo Oscuro'),
                  value: isDarkMode,
                  onChanged: (value) {
                    themeNotifier.toggleTheme();
                  },
                ),
                
                const Divider(),
                
                ListTile(
                  leading: const Icon(Icons.logout, color: AppColors.danger),
                  title: const Text(
                    'Cerrar Sesión',
                    style: TextStyle(color: AppColors.danger),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _showLogoutDialog(context, ref);
                  },
                ),
              ],
            ),
          ),
          
          // Footer del drawer
          Container(
            padding: const EdgeInsets.all(16),
            child: const Text(
              'TRB v1.0.0\nConquista tu espacio, corre y pedalea Canarias',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Territorio Runner Bikers',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.location_on,
        size: 48,
        color: AppColors.primaryBlue,
      ),
      children: [
        const Text(
          'Conquista tu espacio, corre y pedalea Canarias.\n\n'
          'Una aplicación gamificada para corredores y ciclistas '
          'de las Islas Canarias que permite conquistar territorios '
          'reales mientras se practica deporte.',
        ),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authProvider.notifier).signOut();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }
}