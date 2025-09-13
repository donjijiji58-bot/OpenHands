# TRB - Territorio Runner Bikers Web

> **Conquista tu espacio, corre y pedalea Canarias**

La primera plataforma web gamificada donde corredores y ciclistas de las Islas Canarias conquistan territorios reales, compiten, socializan y monitorizan su salud de forma inmersiva.

## 🚀 Características Principales

- **🗺️ Conquista Territorial Real**: Calles, senderos y barrios reales de Canarias
- **🎮 Gamificación Avanzada**: Sistema de puntos, logros, niveles y misiones
- **👥 Comunidad Competitiva**: Clanes isleños, rankings y eventos masivos
- **💪 Monitoreo de Salud**: Integración con wearables y análisis IA
- **🏝️ Identidad Canaria**: Inspirado en la bandera y cultura local
- **📱 PWA Optimizada**: Experiencia móvil nativa en el navegador

## 🛠️ Stack Tecnológico

### Frontend
- **Next.js 14** - Framework React con App Router
- **TypeScript** - Tipado estático
- **Tailwind CSS** - Estilos utilitarios
- **Framer Motion** - Animaciones fluidas
- **Radix UI** - Componentes accesibles
- **Zustand** - Gestión de estado
- **React Query** - Gestión de datos del servidor

### Backend & Servicios
- **Firebase Auth** - Autenticación
- **Firestore** - Base de datos NoSQL
- **Firebase Storage** - Almacenamiento de archivos
- **Firebase Realtime Database** - Datos en tiempo real
- **Google Maps API** - Mapas y geolocalización
- **Vercel** - Despliegue y hosting

### Integraciones
- **Apple HealthKit** - Datos de salud iOS
- **Google Fit** - Datos de salud Android
- **Strava API** - Sincronización de actividades
- **Garmin Connect** - Dispositivos wearables
- **OneSignal** - Notificaciones push

## 📦 Instalación y Configuración

### Prerrequisitos
- Node.js 18+ 
- npm 8+
- Cuenta de Firebase
- API Key de Google Maps

### 1. Clonar el repositorio
```bash
git clone https://github.com/trb-canarias/territorio-runner-bikers-web.git
cd territorio-runner-bikers-web
```

### 2. Instalar dependencias
```bash
npm install
```

### 3. Configurar variables de entorno
```bash
cp .env.example .env.local
```

Edita `.env.local` con tus credenciales:
```env
# Firebase Configuration
NEXT_PUBLIC_FIREBASE_API_KEY=tu-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=tu-proyecto.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=tu-proyecto-id
# ... más variables

# Google Maps
NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=tu-google-maps-key

# Firebase Admin (para APIs)
FIREBASE_ADMIN_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\ntu-private-key\n-----END PRIVATE KEY-----\n"
FIREBASE_ADMIN_CLIENT_EMAIL=firebase-adminsdk-xxxxx@tu-proyecto.iam.gserviceaccount.com
```

### 4. Configurar Firebase
1. Crea un proyecto en [Firebase Console](https://console.firebase.google.com)
2. Habilita Authentication (Email/Password, Google, Apple)
3. Crea una base de datos Firestore
4. Configura Storage
5. Genera credenciales de Admin SDK

### 5. Configurar Google Maps
1. Ve a [Google Cloud Console](https://console.cloud.google.com)
2. Habilita Maps JavaScript API
3. Crea una API Key
4. Configura restricciones de dominio

### 6. Ejecutar en desarrollo
```bash
npm run dev
```

La aplicación estará disponible en `http://localhost:3000`

## 🚀 Despliegue en Vercel

### Despliegue Automático
1. Conecta tu repositorio a Vercel
2. Configura las variables de entorno en Vercel Dashboard
3. El despliegue se ejecutará automáticamente

### Despliegue Manual
```bash
# Instalar Vercel CLI
npm i -g vercel

# Desplegar
vercel --prod
```

### Variables de Entorno en Vercel
Configura estas variables en Vercel Dashboard:
- `NEXT_PUBLIC_FIREBASE_API_KEY`
- `NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN`
- `NEXT_PUBLIC_FIREBASE_PROJECT_ID`
- `FIREBASE_ADMIN_PRIVATE_KEY`
- `FIREBASE_ADMIN_CLIENT_EMAIL`
- `NEXT_PUBLIC_GOOGLE_MAPS_API_KEY`

## 📁 Estructura del Proyecto

```
territorio-runner-bikers-web/
├── src/
│   ├── app/                    # App Router (Next.js 14)
│   │   ├── api/               # API Routes
│   │   ├── dashboard/         # Dashboard pages
│   │   ├── auth/              # Authentication pages
│   │   └── globals.css        # Global styles
│   ├── components/            # React components
│   │   ├── ui/               # Base UI components
│   │   ├── layout/           # Layout components
│   │   ├── sections/         # Page sections
│   │   └── providers/        # Context providers
│   ├── lib/                   # Utilities and configurations
│   │   ├── firebase.ts       # Firebase client config
│   │   ├── firebase-admin.ts # Firebase admin config
│   │   └── utils.ts          # Helper functions
│   ├── hooks/                 # Custom React hooks
│   ├── store/                 # State management
│   ├── types/                 # TypeScript definitions
│   └── styles/                # Additional styles
├── public/                    # Static assets
│   ├── images/               # Images and graphics
│   ├── icons/                # App icons
│   └── manifest.json         # PWA manifest
├── api/                       # External API integrations
├── docs/                      # Documentation
└── deployment/                # Deployment scripts
```

## 🎨 Guía de Estilos

### Colores de Marca
```css
/* TRB Brand Colors */
--trb-primary-blue: #0033A0;
--trb-secondary-blue: #0057C2;
--trb-primary-yellow: #FFD700;
--trb-secondary-yellow: #FFDC00;
--trb-text-primary: #1A1A1A;
--trb-background-primary: #FFFFFF;
--trb-neutral-gray: #F2F2F2;
```

### Tipografías
- **Títulos**: Montserrat (Bold, SemiBold)
- **Texto**: Roboto (Regular, Medium)
- **Monospace**: JetBrains Mono

### Componentes Personalizados
```tsx
// Botón primario
<button className="trb-button-primary">
  Conquistar Territorio
</button>

// Card con estilo TRB
<div className="trb-card">
  <h3 className="trb-text-gradient">Título</h3>
</div>

// Gradiente de marca
<div className="trb-gradient-primary">
  Contenido con gradiente
</div>
```

## 🔧 Scripts Disponibles

```bash
# Desarrollo
npm run dev              # Servidor de desarrollo
npm run build            # Build de producción
npm run start            # Servidor de producción
npm run lint             # Linting con ESLint
npm run type-check       # Verificación de tipos

# Testing
npm run test             # Ejecutar tests
npm run test:watch       # Tests en modo watch
npm run test:coverage    # Coverage de tests

# Análisis
npm run analyze          # Análisis del bundle
```

## 🧪 Testing

### Configuración de Tests
- **Jest** - Framework de testing
- **Testing Library** - Utilities para React
- **MSW** - Mock Service Worker para APIs

### Ejecutar Tests
```bash
# Todos los tests
npm run test

# Tests específicos
npm run test -- --testNamePattern="Auth"

# Coverage
npm run test:coverage
```

## 📱 PWA (Progressive Web App)

La aplicación está configurada como PWA con:
- **Service Worker** - Caché offline
- **Web App Manifest** - Instalación en dispositivos
- **Push Notifications** - Notificaciones nativas
- **Offline Support** - Funcionalidad sin conexión

### Instalar como App
1. Abre la web en Chrome/Safari
2. Busca el ícono "Instalar" en la barra de direcciones
3. Sigue las instrucciones de instalación

## 🔒 Seguridad

### Medidas Implementadas
- **HTTPS Obligatorio** - Certificados SSL
- **CSP Headers** - Content Security Policy
- **CORS Configurado** - Cross-Origin Resource Sharing
- **Rate Limiting** - Límites de peticiones
- **Input Sanitization** - Validación de datos
- **JWT Tokens** - Autenticación segura

### Firebase Security Rules
```javascript
// Ejemplo de reglas de Firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only access their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Territories are public for reading
    match /territories/{territoryId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## 📊 Analytics y Monitoreo

### Herramientas Configuradas
- **Firebase Analytics** - Eventos de usuario
- **Google Analytics 4** - Métricas web
- **Vercel Analytics** - Performance
- **Sentry** - Error tracking
- **Firebase Performance** - Monitoreo de rendimiento

### Eventos Personalizados
```typescript
// Ejemplo de tracking de eventos
import { logEvent } from 'firebase/analytics'

// Conquista de territorio
logEvent(analytics, 'territory_conquer', {
  territory_id: 'gran-canaria-vegueta-001',
  user_level: 15,
  points_earned: 150
})

// Unión a clan
logEvent(analytics, 'clan_join', {
  clan_id: 'runners-canarios',
  clan_level: 12
})
```

## 🌍 Internacionalización (i18n)

### Idiomas Soportados
- **Español (es)** - Idioma principal
- **Inglés (en)** - Para turistas
- **Alemán (de)** - Mercado turístico importante

### Configuración
```typescript
// next-i18next.config.js
module.exports = {
  i18n: {
    defaultLocale: 'es',
    locales: ['es', 'en', 'de'],
  },
}
```

## 🤝 Contribución

### Proceso de Contribución
1. Fork el repositorio
2. Crea una rama feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -am 'Añadir nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Crea un Pull Request

### Estándares de Código
- **ESLint** - Linting automático
- **Prettier** - Formateo de código
- **Husky** - Git hooks
- **Conventional Commits** - Formato de commits

### Commit Messages
```bash
feat: añadir sistema de conquista territorial
fix: corregir error en autenticación
docs: actualizar README con instrucciones
style: mejorar estilos de botones
refactor: optimizar componente de mapa
test: añadir tests para API de territorios
```

## 📞 Soporte y Contacto

### Equipo TRB
- **Email**: dev@trb-canarias.com
- **Discord**: [Servidor TRB](https://discord.gg/trb-canarias)
- **GitHub**: [Issues](https://github.com/trb-canarias/territorio-runner-bikers-web/issues)
- **Documentación**: [docs.trb-canarias.com](https://docs.trb-canarias.com)

### Reportar Bugs
1. Busca si el bug ya está reportado
2. Crea un nuevo issue con:
   - Descripción detallada
   - Pasos para reproducir
   - Screenshots si aplica
   - Información del navegador/dispositivo

### Solicitar Funcionalidades
1. Revisa el roadmap actual
2. Crea un issue con etiqueta `enhancement`
3. Describe la funcionalidad y su valor
4. Incluye mockups si es posible

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo [LICENSE](LICENSE) para más detalles.

## 🙏 Agradecimientos

- **Gobierno de Canarias** - Apoyo institucional
- **Turismo de Canarias** - Colaboración estratégica
- **Federación Canaria de Atletismo** - Asesoramiento deportivo
- **Comunidad Open Source** - Herramientas y librerías
- **Beta Testers** - Feedback invaluable

---

## 🗺️ Roadmap

### Q1 2025 - MVP
- [x] Autenticación y perfiles
- [x] Sistema de mapas básico
- [x] Conquista territorial
- [x] Gamificación inicial
- [ ] Beta pública en Gran Canaria

### Q2 2025 - Expansión
- [ ] Todas las Islas Canarias
- [ ] Clanes y competiciones
- [ ] Integración con wearables
- [ ] App móvil nativa

### Q3 2025 - Crecimiento
- [ ] 10,000 usuarios activos
- [ ] Eventos oficiales
- [ ] Partnerships comerciales
- [ ] Monetización premium

### Q4 2025 - Escalado
- [ ] Expansión península
- [ ] API pública
- [ ] Realidad aumentada
- [ ] Inteligencia artificial

---

**¡Únete a la conquista de Canarias! 🏝️🏃‍♂️🚴‍♀️**

*Hecho con ❤️ en Las Palmas de Gran Canaria*