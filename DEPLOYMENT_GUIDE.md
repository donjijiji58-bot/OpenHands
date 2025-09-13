# 🚀 TRB - Guía de Despliegue en Vercel

Esta guía te llevará paso a paso para desplegar **Territorio Runner Bikers** en Vercel de forma optimizada y lista para producción.

## 📋 Prerrequisitos

### Cuentas Necesarias
- ✅ Cuenta de [Vercel](https://vercel.com)
- ✅ Cuenta de [Firebase](https://console.firebase.google.com)
- ✅ Cuenta de [Google Cloud](https://console.cloud.google.com) (para Maps API)
- ✅ Repositorio en GitHub/GitLab/Bitbucket

### Herramientas Locales
- ✅ Node.js 18+
- ✅ npm 8+
- ✅ Git
- ✅ Vercel CLI (opcional)

## 🔧 Configuración Previa

### 1. Configurar Firebase

#### Crear Proyecto Firebase
```bash
# 1. Ve a https://console.firebase.google.com
# 2. Crea un nuevo proyecto: "territorio-runner-bikers"
# 3. Habilita Google Analytics (opcional)
```

#### Configurar Authentication
```bash
# En Firebase Console:
# 1. Authentication > Sign-in method
# 2. Habilitar Email/Password
# 3. Habilitar Google (opcional)
# 4. Habilitar Apple (opcional)
# 5. Configurar dominios autorizados: tu-dominio.vercel.app
```

#### Configurar Firestore
```bash
# En Firebase Console:
# 1. Firestore Database > Create database
# 2. Modo: Start in test mode (cambiar a producción después)
# 3. Ubicación: europe-west3 (Frankfurt) - más cerca de España
```

#### Configurar Storage
```bash
# En Firebase Console:
# 1. Storage > Get started
# 2. Modo: Start in test mode
# 3. Ubicación: europe-west3
```

#### Configurar Realtime Database
```bash
# En Firebase Console:
# 1. Realtime Database > Create database
# 2. Ubicación: europe-west1 (Bélgica)
# 3. Reglas: Start in test mode
```

#### Generar Credenciales Admin
```bash
# En Firebase Console:
# 1. Project Settings > Service accounts
# 2. Generate new private key
# 3. Descargar el archivo JSON
# 4. Guardar las credenciales para variables de entorno
```

### 2. Configurar Google Maps

#### Crear API Key
```bash
# 1. Ve a https://console.cloud.google.com
# 2. Selecciona tu proyecto Firebase
# 3. APIs & Services > Credentials
# 4. Create Credentials > API Key
# 5. Restrict Key > HTTP referrers
# 6. Añadir dominios: *.vercel.app, tu-dominio.com
```

#### Habilitar APIs Necesarias
```bash
# En Google Cloud Console:
# 1. APIs & Services > Library
# 2. Habilitar:
#    - Maps JavaScript API
#    - Places API
#    - Geocoding API
#    - Directions API
#    - Distance Matrix API
```

### 3. Preparar Variables de Entorno

#### Crear archivo de variables
```bash
# Crea un archivo temporal con todas las variables
# NO subir este archivo a Git

# Firebase Public
NEXT_PUBLIC_FIREBASE_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=territorio-runner-bikers.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=territorio-runner-bikers
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=territorio-runner-bikers.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=123456789012
NEXT_PUBLIC_FIREBASE_APP_ID=1:123456789012:web:abcdef123456789012345678
NEXT_PUBLIC_FIREBASE_MEASUREMENT_ID=G-XXXXXXXXXX

# Firebase Admin (Server-side)
FIREBASE_ADMIN_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC...\n-----END PRIVATE KEY-----\n"
FIREBASE_ADMIN_CLIENT_EMAIL=firebase-adminsdk-xxxxx@territorio-runner-bikers.iam.gserviceaccount.com
FIREBASE_ADMIN_PROJECT_ID=territorio-runner-bikers

# Database
FIREBASE_DATABASE_URL=https://territorio-runner-bikers-default-rtdb.europe-west1.firebasedatabase.app

# Google Maps
NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

# NextAuth
NEXTAUTH_SECRET=tu-secret-super-seguro-de-32-caracteres-minimo
NEXTAUTH_URL=https://tu-dominio.vercel.app

# App URLs
NEXT_PUBLIC_APP_URL=https://tu-dominio.vercel.app
NEXT_PUBLIC_API_URL=https://tu-dominio.vercel.app/api
```

## 🚀 Despliegue en Vercel

### Opción 1: Despliegue Automático (Recomendado)

#### 1. Conectar Repositorio
```bash
# 1. Ve a https://vercel.com/dashboard
# 2. New Project
# 3. Import Git Repository
# 4. Selecciona tu repositorio TRB
# 5. Configure Project:
#    - Framework Preset: Next.js
#    - Root Directory: ./
#    - Build Command: npm run build
#    - Output Directory: .next
#    - Install Command: npm install
```

#### 2. Configurar Variables de Entorno
```bash
# En Vercel Dashboard:
# 1. Project Settings > Environment Variables
# 2. Añadir TODAS las variables del archivo anterior
# 3. Marcar como "Production", "Preview", "Development" según necesites
```

#### 3. Configurar Dominios
```bash
# En Vercel Dashboard:
# 1. Project Settings > Domains
# 2. Añadir dominio personalizado: trb-canarias.com
# 3. Configurar DNS según instrucciones
# 4. Habilitar HTTPS automático
```

#### 4. Desplegar
```bash
# El despliegue se ejecuta automáticamente al hacer push
git add .
git commit -m "feat: configuración inicial para producción"
git push origin main

# Vercel detectará el push y desplegará automáticamente
```

### Opción 2: Despliegue Manual con CLI

#### 1. Instalar Vercel CLI
```bash
npm i -g vercel
```

#### 2. Login y Configurar
```bash
# Login en Vercel
vercel login

# Configurar proyecto
vercel

# Seguir las instrucciones:
# ? Set up and deploy "~/territorio-runner-bikers-web"? [Y/n] y
# ? Which scope do you want to deploy to? [tu-usuario]
# ? Link to existing project? [y/N] n
# ? What's your project's name? territorio-runner-bikers
# ? In which directory is your code located? ./
```

#### 3. Configurar Variables de Entorno
```bash
# Añadir variables una por una
vercel env add NEXT_PUBLIC_FIREBASE_API_KEY
# Pegar el valor cuando se solicite
# Seleccionar: Production, Preview, Development

# O usar archivo .env
vercel env pull .env.local
# Editar .env.local con tus valores
vercel env push .env.local
```

#### 4. Desplegar a Producción
```bash
# Despliegue de producción
vercel --prod

# El comando mostrará la URL de producción
# ✅ Production: https://territorio-runner-bikers.vercel.app
```

## ⚙️ Configuración Avanzada

### 1. Configurar vercel.json
```json
{
  "version": 2,
  "name": "territorio-runner-bikers",
  "alias": ["trb-canarias.com", "www.trb-canarias.com"],
  
  "build": {
    "env": {
      "NEXT_PUBLIC_GOOGLE_MAPS_API_KEY": "@google-maps-api-key",
      "NEXT_PUBLIC_FIREBASE_API_KEY": "@firebase-api-key",
      "FIREBASE_ADMIN_PRIVATE_KEY": "@firebase-admin-private-key"
    }
  },
  
  "functions": {
    "src/app/api/**/*.ts": {
      "runtime": "nodejs18.x",
      "maxDuration": 30
    }
  },
  
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        {
          "key": "X-Frame-Options",
          "value": "DENY"
        },
        {
          "key": "X-Content-Type-Options",
          "value": "nosniff"
        },
        {
          "key": "Referrer-Policy",
          "value": "strict-origin-when-cross-origin"
        }
      ]
    }
  ],
  
  "redirects": [
    {
      "source": "/home",
      "destination": "/",
      "permanent": true
    }
  ],
  
  "crons": [
    {
      "path": "/api/cron/update-leaderboards",
      "schedule": "0 */6 * * *"
    }
  ]
}
```

### 2. Configurar next.config.js para Producción
```javascript
/** @type {import('next').NextConfig} */
const nextConfig = {
  // Optimización para Vercel
  output: 'standalone',
  
  // Configuración de imágenes
  images: {
    domains: [
      'firebasestorage.googleapis.com',
      'lh3.googleusercontent.com'
    ],
    formats: ['image/webp', 'image/avif'],
  },
  
  // Headers de seguridad
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: [
          {
            key: 'X-Frame-Options',
            value: 'DENY'
          },
          {
            key: 'X-Content-Type-Options',
            value: 'nosniff'
          }
        ]
      }
    ]
  },
  
  // Configuración de webpack
  webpack: (config, { isServer }) => {
    if (isServer) {
      config.externals.push({
        'firebase-admin': 'commonjs firebase-admin',
      })
    }
    return config
  },
  
  // Optimizaciones
  compiler: {
    removeConsole: process.env.NODE_ENV === 'production',
  },
  
  // Configuración experimental
  experimental: {
    serverComponentsExternalPackages: ['firebase-admin'],
  },
}

module.exports = nextConfig
```

### 3. Configurar Firebase Security Rules

#### Firestore Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only access their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Territories are public for reading, authenticated for writing
    match /territories/{territoryId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    // Activities belong to users
    match /activities/{activityId} {
      allow read, write: if request.auth != null && 
        request.auth.uid == resource.data.userId;
    }
    
    // Clans are public for reading
    match /clans/{clanId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    // Events are public
    match /events/{eventId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

#### Storage Rules
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // User profile images
    match /users/{userId}/profile/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Activity images
    match /activities/{userId}/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Public assets
    match /public/{allPaths=**} {
      allow read: if true;
      allow write: if false;
    }
  }
}
```

#### Realtime Database Rules
```json
{
  "rules": {
    "users": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    },
    "territories": {
      ".read": true,
      ".write": "auth != null"
    },
    "leaderboards": {
      ".read": true,
      ".write": false
    },
    "realtime_activities": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    }
  }
}
```

## 🔒 Configuración de Seguridad

### 1. Variables de Entorno Seguras
```bash
# En Vercel Dashboard, marcar como sensibles:
# - FIREBASE_ADMIN_PRIVATE_KEY
# - NEXTAUTH_SECRET
# - API keys de terceros

# Usar Vercel Secrets para variables críticas
vercel secrets add firebase-admin-private-key "-----BEGIN PRIVATE KEY-----..."
vercel secrets add nextauth-secret "tu-secret-super-seguro"
```

### 2. Configurar CORS
```typescript
// src/lib/cors.ts
import { NextRequest, NextResponse } from 'next/server'

export function corsHeaders(origin?: string) {
  const allowedOrigins = [
    'https://trb-canarias.com',
    'https://www.trb-canarias.com',
    'https://territorio-runner-bikers.vercel.app'
  ]
  
  const isAllowed = !origin || allowedOrigins.includes(origin)
  
  return {
    'Access-Control-Allow-Origin': isAllowed ? (origin || '*') : 'null',
    'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type, Authorization',
    'Access-Control-Max-Age': '86400',
  }
}
```

### 3. Rate Limiting
```typescript
// src/lib/rate-limit.ts
import { NextRequest } from 'next/server'

const rateLimitMap = new Map()

export function rateLimit(request: NextRequest, limit = 10, window = 60000) {
  const ip = request.ip || 'anonymous'
  const now = Date.now()
  const windowStart = now - window
  
  const requests = rateLimitMap.get(ip) || []
  const validRequests = requests.filter((time: number) => time > windowStart)
  
  if (validRequests.length >= limit) {
    return false
  }
  
  validRequests.push(now)
  rateLimitMap.set(ip, validRequests)
  
  return true
}
```

## 📊 Monitoreo y Analytics

### 1. Configurar Vercel Analytics
```bash
# En Vercel Dashboard:
# 1. Project Settings > Analytics
# 2. Enable Web Analytics
# 3. Enable Audiences (opcional)
```

### 2. Configurar Firebase Analytics
```typescript
// src/lib/analytics.ts
import { getAnalytics, logEvent } from 'firebase/analytics'
import { analytics } from '@/lib/firebase'

export function trackEvent(eventName: string, parameters?: any) {
  if (analytics) {
    logEvent(analytics, eventName, parameters)
  }
}

// Eventos personalizados
export const EVENTS = {
  TERRITORY_CONQUER: 'territory_conquer',
  USER_REGISTER: 'user_register',
  CLAN_JOIN: 'clan_join',
  ACTIVITY_COMPLETE: 'activity_complete',
}
```

### 3. Configurar Error Tracking
```bash
# Instalar Sentry
npm install @sentry/nextjs

# Configurar sentry.client.config.js
import * as Sentry from '@sentry/nextjs'

Sentry.init({
  dsn: process.env.SENTRY_DSN,
  environment: process.env.NODE_ENV,
  tracesSampleRate: 1.0,
})
```

## 🚀 Optimización de Performance

### 1. Configurar CDN
```javascript
// next.config.js
module.exports = {
  images: {
    loader: 'custom',
    loaderFile: './src/lib/image-loader.js',
  },
}

// src/lib/image-loader.js
export default function cloudinaryLoader({ src, width, quality }) {
  const params = ['f_auto', 'c_limit', `w_${width}`, `q_${quality || 'auto'}`]
  return `https://res.cloudinary.com/trb-canarias/image/fetch/${params.join(',')}/${src}`
}
```

### 2. Configurar Caché
```typescript
// src/lib/cache.ts
export const CACHE_TIMES = {
  STATIC: 60 * 60 * 24 * 30, // 30 días
  DYNAMIC: 60 * 5, // 5 minutos
  REALTIME: 0, // Sin caché
}

export function setCacheHeaders(response: Response, maxAge: number) {
  response.headers.set('Cache-Control', `public, max-age=${maxAge}`)
  return response
}
```

### 3. Lazy Loading
```typescript
// Componentes con lazy loading
import dynamic from 'next/dynamic'

const MapComponent = dynamic(() => import('@/components/map'), {
  loading: () => <MapSkeleton />,
  ssr: false,
})

const ChartComponent = dynamic(() => import('@/components/chart'), {
  loading: () => <ChartSkeleton />,
})
```

## 🔄 CI/CD y Automatización

### 1. GitHub Actions
```yaml
# .github/workflows/deploy.yml
name: Deploy to Vercel

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'
      
      - name: Install dependencies
        run: npm ci
      
      - name: Run tests
        run: npm run test
      
      - name: Build project
        run: npm run build
      
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v25
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
          vercel-args: '--prod'
```

### 2. Hooks de Pre-commit
```json
// package.json
{
  "husky": {
    "hooks": {
      "pre-commit": "lint-staged",
      "pre-push": "npm run test"
    }
  },
  "lint-staged": {
    "*.{js,jsx,ts,tsx}": [
      "eslint --fix",
      "prettier --write"
    ]
  }
}
```

## 🧪 Testing en Producción

### 1. Health Checks
```typescript
// src/app/api/health/route.ts
import { NextResponse } from 'next/server'
import { adminDb } from '@/lib/firebase-admin'

export async function GET() {
  try {
    // Test database connection
    await adminDb.collection('health').doc('test').get()
    
    return NextResponse.json({
      status: 'healthy',
      timestamp: new Date().toISOString(),
      services: {
        database: 'connected',
        auth: 'connected',
        storage: 'connected',
      }
    })
  } catch (error) {
    return NextResponse.json(
      { status: 'unhealthy', error: error.message },
      { status: 500 }
    )
  }
}
```

### 2. Smoke Tests
```bash
# Crear script de smoke tests
# scripts/smoke-test.js
const axios = require('axios')

async function smokeTest() {
  const baseUrl = process.env.VERCEL_URL || 'http://localhost:3000'
  
  const tests = [
    { name: 'Home page', url: `${baseUrl}/` },
    { name: 'Health check', url: `${baseUrl}/api/health` },
    { name: 'Auth API', url: `${baseUrl}/api/auth` },
  ]
  
  for (const test of tests) {
    try {
      const response = await axios.get(test.url)
      console.log(`✅ ${test.name}: ${response.status}`)
    } catch (error) {
      console.log(`❌ ${test.name}: ${error.message}`)
    }
  }
}

smokeTest()
```

## 📱 PWA y Offline

### 1. Service Worker
```javascript
// public/sw.js
const CACHE_NAME = 'trb-v1'
const urlsToCache = [
  '/',
  '/static/js/bundle.js',
  '/static/css/main.css',
  '/manifest.json'
]

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then((cache) => cache.addAll(urlsToCache))
  )
})

self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request)
      .then((response) => {
        return response || fetch(event.request)
      })
  )
})
```

### 2. Web App Manifest
```json
{
  "name": "Territorio Runner Bikers",
  "short_name": "TRB",
  "description": "Conquista tu espacio, corre y pedalea Canarias",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#0033A0",
  "theme_color": "#0033A0",
  "icons": [
    {
      "src": "/icons/icon-192x192.png",
      "sizes": "192x192",
      "type": "image/png"
    },
    {
      "src": "/icons/icon-512x512.png",
      "sizes": "512x512",
      "type": "image/png"
    }
  ]
}
```

## 🔍 Troubleshooting

### Problemas Comunes

#### 1. Error de Variables de Entorno
```bash
# Error: Missing environment variable
# Solución: Verificar que todas las variables estén configuradas
vercel env ls
```

#### 2. Error de Firebase Admin
```bash
# Error: Firebase Admin SDK not initialized
# Solución: Verificar formato de FIREBASE_ADMIN_PRIVATE_KEY
# Debe incluir \n literales, no saltos de línea reales
```

#### 3. Error de Google Maps
```bash
# Error: Google Maps API key invalid
# Solución: Verificar restricciones de dominio en Google Cloud Console
```

#### 4. Error de Build
```bash
# Error: Build failed
# Solución: Verificar logs en Vercel Dashboard
# Comprobar que todas las dependencias estén instaladas
```

### Logs y Debugging
```bash
# Ver logs en tiempo real
vercel logs

# Ver logs de una función específica
vercel logs --function=api/auth

# Ver logs de build
vercel logs --build
```

## 📞 Soporte

### Recursos de Ayuda
- **Vercel Docs**: https://vercel.com/docs
- **Firebase Docs**: https://firebase.google.com/docs
- **Next.js Docs**: https://nextjs.org/docs
- **TRB Discord**: https://discord.gg/trb-canarias

### Contacto del Equipo
- **Email**: dev@trb-canarias.com
- **GitHub Issues**: https://github.com/trb-canarias/territorio-runner-bikers-web/issues

---

## ✅ Checklist de Despliegue

### Pre-Despliegue
- [ ] Firebase proyecto configurado
- [ ] Google Maps API configurada
- [ ] Variables de entorno preparadas
- [ ] Dominios DNS configurados
- [ ] Tests pasando localmente

### Despliegue
- [ ] Proyecto conectado a Vercel
- [ ] Variables de entorno configuradas
- [ ] Build exitoso
- [ ] Dominio personalizado configurado
- [ ] HTTPS habilitado

### Post-Despliegue
- [ ] Health check funcionando
- [ ] Smoke tests pasando
- [ ] Analytics configurado
- [ ] Error tracking activo
- [ ] Performance monitoring activo
- [ ] Security rules aplicadas

### Verificación Final
- [ ] Registro de usuario funciona
- [ ] Login/logout funciona
- [ ] Mapa se carga correctamente
- [ ] APIs responden correctamente
- [ ] PWA instalable
- [ ] Notificaciones funcionan

---

**¡Tu aplicación TRB está lista para conquistar Canarias! 🏝️🚀**

*¿Necesitas ayuda? Contacta al equipo de desarrollo en dev@trb-canarias.com*