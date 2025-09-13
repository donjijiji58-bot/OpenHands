import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/providers/app_providers.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/pages/auth_page.dart';
import 'main_navigation.dart';

/// Wrapper principal que maneja el estado de autenticación
class AppWrapper extends ConsumerWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: _buildContent(authState),
      ),
    );
  }

  Widget _buildContent(AuthState authState) {
    switch (authState.status) {
      case AuthStatus.initial:
      case AuthStatus.loading:
        return const LoadingScreen();
      
      case AuthStatus.authenticated:
        return const MainNavigation();
      
      case AuthStatus.unauthenticated:
        return const AuthPage();
    }
  }
}

/// Pantalla de carga
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.gradientPrimary,
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo placeholder
            CircleAvatar(
              radius: 60,
              backgroundColor: AppColors.backgroundPrimary,
              child: Icon(
                Icons.location_on,
                size: 60,
                color: AppColors.primaryBlue,
              ),
            ),
            
            SizedBox(height: 32),
            
            // Título
            Text(
              'TRB',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.backgroundPrimary,
              ),
            ),
            
            SizedBox(height: 8),
            
            // Subtítulo
            Text(
              'Territorio Runner Bikers',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: AppColors.backgroundPrimary,
              ),
            ),
            
            SizedBox(height: 48),
            
            // Indicador de carga
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.backgroundPrimary,
                ),
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}