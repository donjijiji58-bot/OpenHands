import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_colors.dart';
import 'core/services/firebase_service.dart';
import 'core/services/location_service.dart';
import 'core/services/notification_service.dart';
import 'shared/providers/app_providers.dart';
import 'features/app/presentation/pages/app_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configurar orientación de pantalla
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Configurar barra de estado
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.backgroundPrimary,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  // Inicializar Hive para almacenamiento local
  await Hive.initFlutter();
  
  // Inicializar Firebase
  await Firebase.initializeApp();
  
  // Inicializar servicios
  await _initializeServices();
  
  runApp(
    const ProviderScope(
      child: TRBApp(),
    ),
  );
}

/// Inicializa los servicios principales de la aplicación
Future<void> _initializeServices() async {
  try {
    // Inicializar servicio de Firebase
    await FirebaseService.initialize();
    
    // Inicializar servicio de ubicación
    await LocationService.initialize();
    
    // Inicializar servicio de notificaciones
    await NotificationService.initialize();
    
    print('✅ Servicios inicializados correctamente');
  } catch (e) {
    print('❌ Error inicializando servicios: $e');
  }
}

/// Aplicación principal TRB
class TRBApp extends ConsumerWidget {
  const TRBApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Observar el estado del tema
    final isDarkMode = ref.watch(themeProvider);
    
    return MaterialApp(
      title: 'Territorio Runner Bikers',
      debugShowCheckedModeBanner: false,
      
      // Configuración de tema
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      
      // Configuración de localización
      locale: const Locale('es', 'ES'),
      supportedLocales: const [
        Locale('es', 'ES'), // Español (España)
        Locale('en', 'US'), // Inglés (Estados Unidos)
      ],
      
      // Página inicial
      home: const AppWrapper(),
      
      // Configuración del builder para manejar errores
      builder: (context, child) {
        return MediaQuery(
          // Configurar el texto para que no escale automáticamente
          data: MediaQuery.of(context).copyWith(
            textScaleFactor: 1.0,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}

/// Página de carga inicial
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));
    
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
    ));
    
    _animationController.forward();
    
    // Navegar a la aplicación principal después de la animación
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const AppWrapper(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.gradientPrimary,
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo placeholder
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundPrimary,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: AppTheme.strongShadow,
                        ),
                        child: const Icon(
                          Icons.location_on,
                          size: 60,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Título
                      Text(
                        'TRB',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.backgroundPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      
                      const SizedBox(height: 8),
                      
                      // Subtítulo
                      Text(
                        'Territorio Runner Bikers',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.backgroundPrimary.withOpacity(0.9),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Slogan
                      Text(
                        'Conquista tu espacio, corre y pedalea Canarias',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.backgroundPrimary.withOpacity(0.8),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      
                      const SizedBox(height: 48),
                      
                      // Indicador de carga
                      const SizedBox(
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
            },
          ),
        ),
      ),
    );
  }
}