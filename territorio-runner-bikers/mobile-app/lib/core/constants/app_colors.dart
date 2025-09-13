import 'package:flutter/material.dart';

/// TRB - Territorio Runner Bikers
/// Paleta de colores oficial inspirada en la bandera de Canarias
class AppColors {
  AppColors._();

  // ========================================
  // COLORES PRIMARIOS
  // ========================================
  
  /// Azul Principal - Inspirado en el azul de la bandera canaria
  static const Color primaryBlue = Color(0xFF0033A0);
  
  /// Azul Secundario - Variante más clara para elementos interactivos
  static const Color secondaryBlue = Color(0xFF0057C2);
  
  /// Amarillo Principal - Inspirado en el amarillo de la bandera canaria
  static const Color primaryYellow = Color(0xFFFFD700);
  
  /// Amarillo Secundario - Variante más intensa para acentos
  static const Color secondaryYellow = Color(0xFFFFDC00);

  // ========================================
  // COLORES NEUTROS
  // ========================================
  
  /// Texto Principal
  static const Color textPrimary = Color(0xFF1A1A1A);
  
  /// Texto Secundario
  static const Color textSecondary = Color(0xFF666666);
  
  /// Texto Terciario
  static const Color textTertiary = Color(0xFF999999);
  
  /// Fondo Principal
  static const Color backgroundPrimary = Color(0xFFFFFFFF);
  
  /// Fondo Secundario
  static const Color backgroundSecondary = Color(0xFFF8F9FA);
  
  /// Gris Neutro para elementos secundarios
  static const Color neutralGray = Color(0xFFF2F2F2);
  
  /// Gris Medio para bordes
  static const Color borderGray = Color(0xFFE0E0E0);

  // ========================================
  // COLORES DE GAMIFICACIÓN
  // ========================================
  
  /// Territorio Conquistado - Azul semitransparente
  static const Color conqueredTerritory = Color(0xB30033A0);
  static const Color conqueredTerritoryLight = Color(0x4D0033A0);
  static const Color conqueredTerritoryDark = Color(0xE60033A0);
  
  /// Territorio Libre - Gris muy claro
  static const Color freeTerritory = Color(0x80F2F2F2);
  static const Color freeTerritoryBorder = Color(0xCCE0E0E0);
  
  /// Territorio en Disputa - Amarillo pulsante
  static const Color disputedTerritory = Color(0xCCFFD700);
  static const Color disputedTerritoryLight = Color(0x66FFD700);
  static const Color disputedTerritoryDark = Color(0xFFFFD700);
  
  /// Territorio Defendido - Azul intenso
  static const Color defendedTerritory = Color(0xE60057C2);
  static const Color defendedTerritoryBorder = Color(0xFF0057C2);

  // ========================================
  // COLORES DE ESTADO
  // ========================================
  
  /// Éxito/Victoria
  static const Color success = Color(0xFF28A745);
  static const Color successLight = Color(0x1A28A745);
  
  /// Advertencia
  static const Color warning = Color(0xFFFFC107);
  static const Color warningLight = Color(0x1AFFC107);
  
  /// Error/Peligro
  static const Color danger = Color(0xFFDC3545);
  static const Color dangerLight = Color(0x1ADC3545);
  
  /// Información
  static const Color info = Color(0xFF17A2B8);
  static const Color infoLight = Color(0x1A17A2B8);

  // ========================================
  // COLORES DE RANKING Y LOGROS
  // ========================================
  
  /// Oro - Primer lugar
  static const Color gold = Color(0xFFFFD700);
  
  /// Plata - Segundo lugar
  static const Color silver = Color(0xFFC0C0C0);
  
  /// Bronce - Tercer lugar
  static const Color bronze = Color(0xFFCD7F32);

  // ========================================
  // COLORES DE ACTIVIDAD DEPORTIVA
  // ========================================
  
  /// Running
  static const Color running = Color(0xFFFF6B6B);
  static const Color runningLight = Color(0x33FF6B6B);
  
  /// Cycling
  static const Color cycling = Color(0xFF4ECDC4);
  static const Color cyclingLight = Color(0x334ECDC4);
  
  /// Híbrido
  static const Color hybrid = Color(0xFF45B7D1);
  static const Color hybridLight = Color(0x3345B7D1);

  // ========================================
  // COLORES ESPECÍFICOS DE ISLAS CANARIAS
  // ========================================
  
  /// Tenerife
  static const Color tenerife = Color(0xFF8B4513);
  
  /// Gran Canaria
  static const Color granCanaria = Color(0xFFDAA520);
  
  /// Lanzarote
  static const Color lanzarote = Color(0xFF2F4F4F);
  
  /// Fuerteventura
  static const Color fuerteventura = Color(0xFFF4A460);
  
  /// La Palma
  static const Color laPalma = Color(0xFF228B22);
  
  /// La Gomera
  static const Color laGomera = Color(0xFF556B2F);
  
  /// El Hierro
  static const Color elHierro = Color(0xFF8FBC8F);

  // ========================================
  // GRADIENTES
  // ========================================
  
  /// Gradiente Principal - Azul
  static const LinearGradient gradientPrimary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, secondaryBlue],
  );
  
  /// Gradiente Secundario - Amarillo
  static const LinearGradient gradientSecondary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryYellow, secondaryYellow],
  );
  
  /// Gradiente de Conquista
  static const LinearGradient gradientConquest = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, primaryYellow],
  );
  
  /// Gradiente de Éxito
  static const LinearGradient gradientSuccess = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [success, Color(0xFF20C997)],
  );
  
  /// Gradiente de Fondo
  static const LinearGradient gradientBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundPrimary, backgroundSecondary],
  );

  /// Gradiente de Oro
  static const LinearGradient gradientGold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
  );
  
  /// Gradiente de Plata
  static const LinearGradient gradientSilver = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFC0C0C0), Color(0xFFA8A8A8)],
  );
  
  /// Gradiente de Bronce
  static const LinearGradient gradientBronze = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFCD7F32), Color(0xFFB8860B)],
  );

  // ========================================
  // MÉTODOS UTILITARIOS
  // ========================================
  
  /// Obtiene el color de una isla específica
  static Color getIslandColor(String islandName) {
    switch (islandName.toLowerCase()) {
      case 'tenerife':
        return tenerife;
      case 'gran canaria':
      case 'grancanaria':
        return granCanaria;
      case 'lanzarote':
        return lanzarote;
      case 'fuerteventura':
        return fuerteventura;
      case 'la palma':
      case 'lapalma':
        return laPalma;
      case 'la gomera':
      case 'lagomera':
        return laGomera;
      case 'el hierro':
      case 'elhierro':
        return elHierro;
      default:
        return primaryBlue;
    }
  }
  
  /// Obtiene el color de una actividad deportiva
  static Color getActivityColor(String activityType) {
    switch (activityType.toLowerCase()) {
      case 'running':
      case 'run':
      case 'correr':
        return running;
      case 'cycling':
      case 'bike':
      case 'ciclismo':
        return cycling;
      case 'hybrid':
      case 'hibrido':
      case 'híbrido':
        return hybrid;
      default:
        return primaryBlue;
    }
  }
  
  /// Obtiene el color de ranking según la posición
  static Color getRankingColor(int position) {
    switch (position) {
      case 1:
        return gold;
      case 2:
        return silver;
      case 3:
        return bronze;
      default:
        return textSecondary;
    }
  }
  
  /// Obtiene el gradiente de ranking según la posición
  static LinearGradient getRankingGradient(int position) {
    switch (position) {
      case 1:
        return gradientGold;
      case 2:
        return gradientSilver;
      case 3:
        return gradientBronze;
      default:
        return const LinearGradient(
          colors: [textSecondary, textSecondary],
        );
    }
  }
  
  /// Obtiene un color con opacidad específica
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  /// Convierte un color a su versión más clara
  static Color lighten(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }
  
  /// Convierte un color a su versión más oscura
  static Color darken(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }
}