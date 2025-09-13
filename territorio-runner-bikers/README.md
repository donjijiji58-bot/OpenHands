# Territorio Runner Bikers (TRB)

**Slogan:** "Conquista tu espacio, corre y pedalea Canarias"

## Descripción del Proyecto

Territorio Runner Bikers (TRB) es una aplicación móvil multiplataforma para iOS y Android que crea un ecosistema gamificado donde corredores y ciclistas de las Islas Canarias conquistan territorios reales (calles, senderos, barrios) sobre el mapa de Google Maps, compiten, socializan y monitorizan su salud de forma inmersiva.

## Características Principales

### 🎨 Identidad Visual
- **Paleta de colores oficial:**
  - Azul: #0033A0
  - Azul secundario: #0057C2
  - Amarillo: #FFD700
  - Amarillo secundario: #FFDC00
  - Texto: #1A1A1A
  - Fondo: #FFFFFF
  - Gris neutro: #F2F2F2

- **Tipografía:**
  - Títulos: Montserrat
  - Texto: Roboto

### 🗺️ Mapa & Geolocalización
- Integración completa con Google Maps SDK
- Datos GeoJSON precisos de todas las Islas Canarias
- Visualización de territorios conquistados, libres y disputados
- Sistema de geofencing para conquista automática
- Zoom hasta nivel 20 con modo 3D

### 🎮 Mecánicas de Juego
- Sistema de conquista territorial calle por calle
- Modo de defensa tras captura (24h)
- Sistema de puntos con multiplicadores especiales
- Equipos/clanes isleños con batallas territoriales
- Misiones diarias/semanales con Realidad Aumentada
- Sistema de logros y recompensas

### 👥 Social y Competitivo
- Leaderboards globales, por isla y modalidad
- Perfiles personalizables con avatares
- Chat grupal y mensajes privados
- Eventos comunitarios recurrentes
- Sistema de invitaciones para retos

### 💪 Salud y Comunidad
- Métricas deportivas en tiempo real
- Consejos personalizados de salud
- Integración con Strava, Garmin, Apple HealthKit
- Calendario de eventos grupales

## Arquitectura Técnica

### Frontend
- **Plataforma:** Flutter/FlutterFlow (multiplataforma nativo)
- **Navegación:** Tab bar con 5 secciones principales
- **UI/UX:** Interfaz ultra limpia con animaciones suaves

### Backend
- **Plataforma:** Bubble.io + Firebase RTDB
- **Base de datos:** Usuarios, Actividades, Territorios, Logros, Equipos

### Integraciones API
- Google Maps SDK (mapa y geolocalización)
- OneSignal (notificaciones push)
- Strava API, Garmin API, Apple HealthKit
- Firebase Analytics

## Estructura del Proyecto

```
territorio-runner-bikers/
├── README.md
├── docs/                    # Documentación técnica
├── design/                  # Assets de diseño y branding
├── mobile-app/             # Aplicación Flutter
├── backend/                # Configuración backend
├── api-integrations/       # Integraciones con APIs externas
├── data/                   # Datos GeoJSON de Canarias
├── marketing/              # Materiales de marketing y pitch
└── deployment/             # Scripts de despliegue
```

## Objetivo

Crear una aplicación deportiva social, fiel al mapa, competitiva y con impacto visual y funcional, lista para captar inversión y escalar en Canarias y globalmente.

## Estado del Desarrollo

🚧 **En desarrollo activo** - Prototipo funcional en construcción

---

*Desarrollado para las Islas Canarias con amor y tecnología de vanguardia* 🏝️