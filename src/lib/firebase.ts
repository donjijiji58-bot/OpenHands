import { initializeApp, getApps, FirebaseApp } from 'firebase/app'
import { getAuth, Auth, connectAuthEmulator } from 'firebase/auth'
import { getFirestore, Firestore, connectFirestoreEmulator } from 'firebase/firestore'
import { getStorage, FirebaseStorage, connectStorageEmulator } from 'firebase/storage'
import { getAnalytics, Analytics, isSupported } from 'firebase/analytics'
import { getMessaging, Messaging, isSupported as isMessagingSupported } from 'firebase/messaging'
import { getDatabase, Database, connectDatabaseEmulator } from 'firebase/database'

// Firebase configuration
const firebaseConfig = {
  apiKey: process.env.NEXT_PUBLIC_FIREBASE_API_KEY,
  authDomain: process.env.NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN,
  projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID,
  storageBucket: process.env.NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET,
  messagingSenderId: process.env.NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID,
  appId: process.env.NEXT_PUBLIC_FIREBASE_APP_ID,
  measurementId: process.env.NEXT_PUBLIC_FIREBASE_MEASUREMENT_ID,
  databaseURL: process.env.FIREBASE_DATABASE_URL,
}

// Validate required environment variables
const requiredEnvVars = [
  'NEXT_PUBLIC_FIREBASE_API_KEY',
  'NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN',
  'NEXT_PUBLIC_FIREBASE_PROJECT_ID',
  'NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET',
  'NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID',
  'NEXT_PUBLIC_FIREBASE_APP_ID',
]

for (const envVar of requiredEnvVars) {
  if (!process.env[envVar]) {
    throw new Error(`Missing required environment variable: ${envVar}`)
  }
}

// Initialize Firebase
let app: FirebaseApp
if (getApps().length === 0) {
  app = initializeApp(firebaseConfig)
} else {
  app = getApps()[0]
}

// Initialize Firebase services
export const auth: Auth = getAuth(app)
export const db: Firestore = getFirestore(app)
export const storage: FirebaseStorage = getStorage(app)
export const realtimeDb: Database = getDatabase(app)

// Initialize Analytics (client-side only)
let analytics: Analytics | null = null
if (typeof window !== 'undefined') {
  isSupported().then((supported) => {
    if (supported) {
      analytics = getAnalytics(app)
    }
  })
}

// Initialize Messaging (client-side only)
let messaging: Messaging | null = null
if (typeof window !== 'undefined') {
  isMessagingSupported().then((supported) => {
    if (supported) {
      messaging = getMessaging(app)
    }
  })
}

// Connect to emulators in development
if (process.env.NODE_ENV === 'development' && typeof window !== 'undefined') {
  const EMULATOR_HOST = 'localhost'
  
  // Auth emulator
  if (!auth.config.emulator) {
    connectAuthEmulator(auth, `http://${EMULATOR_HOST}:9099`, {
      disableWarnings: true,
    })
  }
  
  // Firestore emulator
  if (!db._delegate._databaseId.projectId.includes('demo-')) {
    connectFirestoreEmulator(db, EMULATOR_HOST, 8080)
  }
  
  // Storage emulator
  if (!storage._location.bucket.includes('demo-')) {
    connectStorageEmulator(storage, EMULATOR_HOST, 9199)
  }
  
  // Realtime Database emulator
  if (!realtimeDb._delegate._repoInternal.repoInfo_.host.includes('demo-')) {
    connectDatabaseEmulator(realtimeDb, EMULATOR_HOST, 9000)
  }
}

// Export analytics and messaging (can be null)
export { analytics, messaging }

// Export the app instance
export default app

// Firebase error codes mapping
export const FIREBASE_ERROR_CODES = {
  // Auth errors
  'auth/user-not-found': 'Usuario no encontrado',
  'auth/wrong-password': 'Contraseña incorrecta',
  'auth/email-already-in-use': 'Este email ya está registrado',
  'auth/weak-password': 'La contraseña es muy débil',
  'auth/invalid-email': 'Email inválido',
  'auth/user-disabled': 'Esta cuenta ha sido deshabilitada',
  'auth/too-many-requests': 'Demasiados intentos fallidos. Inténtalo más tarde',
  'auth/network-request-failed': 'Error de conexión. Verifica tu internet',
  'auth/requires-recent-login': 'Necesitas iniciar sesión nuevamente',
  'auth/invalid-verification-code': 'Código de verificación inválido',
  'auth/invalid-verification-id': 'ID de verificación inválido',
  
  // Firestore errors
  'firestore/permission-denied': 'No tienes permisos para realizar esta acción',
  'firestore/not-found': 'Documento no encontrado',
  'firestore/already-exists': 'El documento ya existe',
  'firestore/resource-exhausted': 'Límite de recursos excedido',
  'firestore/failed-precondition': 'Condición previa fallida',
  'firestore/aborted': 'Operación abortada',
  'firestore/out-of-range': 'Valor fuera de rango',
  'firestore/unimplemented': 'Operación no implementada',
  'firestore/internal': 'Error interno del servidor',
  'firestore/unavailable': 'Servicio no disponible temporalmente',
  'firestore/data-loss': 'Pérdida de datos',
  'firestore/unauthenticated': 'Usuario no autenticado',
  
  // Storage errors
  'storage/object-not-found': 'Archivo no encontrado',
  'storage/bucket-not-found': 'Bucket no encontrado',
  'storage/project-not-found': 'Proyecto no encontrado',
  'storage/quota-exceeded': 'Cuota de almacenamiento excedida',
  'storage/unauthenticated': 'Usuario no autenticado',
  'storage/unauthorized': 'No autorizado para esta operación',
  'storage/retry-limit-exceeded': 'Límite de reintentos excedido',
  'storage/invalid-checksum': 'Checksum inválido',
  'storage/canceled': 'Operación cancelada',
  'storage/invalid-event-name': 'Nombre de evento inválido',
  'storage/invalid-url': 'URL inválida',
  'storage/invalid-argument': 'Argumento inválido',
  'storage/no-default-bucket': 'No hay bucket por defecto',
  'storage/cannot-slice-blob': 'No se puede dividir el blob',
  'storage/server-file-wrong-size': 'Tamaño de archivo incorrecto en el servidor',
  
  // Default
  'default': 'Ha ocurrido un error inesperado',
} as const

// Helper function to get user-friendly error message
export function getFirebaseErrorMessage(error: any): string {
  if (error?.code && error.code in FIREBASE_ERROR_CODES) {
    return FIREBASE_ERROR_CODES[error.code as keyof typeof FIREBASE_ERROR_CODES]
  }
  
  if (error?.message) {
    return error.message
  }
  
  return FIREBASE_ERROR_CODES.default
}

// Firebase collections and document references
export const COLLECTIONS = {
  USERS: 'users',
  TERRITORIES: 'territories',
  ACTIVITIES: 'activities',
  CLANS: 'clans',
  EVENTS: 'events',
  ACHIEVEMENTS: 'achievements',
  LEADERBOARDS: 'leaderboards',
  NOTIFICATIONS: 'notifications',
  FEEDBACK: 'feedback',
  ANALYTICS: 'analytics',
} as const

// Firebase security rules helpers
export const SECURITY_RULES = {
  // Check if user owns the document
  isOwner: (uid: string) => `request.auth != null && request.auth.uid == '${uid}'`,
  
  // Check if user is authenticated
  isAuthenticated: () => 'request.auth != null',
  
  // Check if user has specific role
  hasRole: (role: string) => `request.auth != null && request.auth.token.role == '${role}'`,
  
  // Check if document is public
  isPublic: () => "resource.data.privacy == 'public'",
  
  // Check if user is member of clan
  isClanMember: (clanId: string) => `request.auth != null && '${clanId}' in request.auth.token.clans`,
} as const

// Firebase performance monitoring
export const PERFORMANCE_TRACES = {
  AUTH_LOGIN: 'auth_login',
  AUTH_REGISTER: 'auth_register',
  TERRITORY_CONQUEST: 'territory_conquest',
  ACTIVITY_SAVE: 'activity_save',
  LEADERBOARD_LOAD: 'leaderboard_load',
  MAP_LOAD: 'map_load',
  PROFILE_LOAD: 'profile_load',
} as const

// Firebase Analytics events
export const ANALYTICS_EVENTS = {
  // User events
  USER_REGISTER: 'user_register',
  USER_LOGIN: 'user_login',
  USER_LOGOUT: 'user_logout',
  
  // Activity events
  ACTIVITY_START: 'activity_start',
  ACTIVITY_COMPLETE: 'activity_complete',
  ACTIVITY_PAUSE: 'activity_pause',
  ACTIVITY_RESUME: 'activity_resume',
  
  // Territory events
  TERRITORY_CONQUER: 'territory_conquer',
  TERRITORY_DEFEND: 'territory_defend',
  TERRITORY_LOSE: 'territory_lose',
  
  // Social events
  CLAN_JOIN: 'clan_join',
  CLAN_LEAVE: 'clan_leave',
  CLAN_CREATE: 'clan_create',
  EVENT_JOIN: 'event_join',
  FRIEND_ADD: 'friend_add',
  
  // Gamification events
  LEVEL_UP: 'level_up',
  ACHIEVEMENT_UNLOCK: 'achievement_unlock',
  MISSION_COMPLETE: 'mission_complete',
  
  // Premium events
  PREMIUM_SUBSCRIBE: 'premium_subscribe',
  PREMIUM_CANCEL: 'premium_cancel',
  
  // App events
  APP_OPEN: 'app_open',
  SCREEN_VIEW: 'screen_view',
  BUTTON_CLICK: 'button_click',
  FEATURE_USE: 'feature_use',
} as const

// Type definitions for better TypeScript support
export type FirebaseErrorCode = keyof typeof FIREBASE_ERROR_CODES
export type CollectionName = typeof COLLECTIONS[keyof typeof COLLECTIONS]
export type AnalyticsEvent = typeof ANALYTICS_EVENTS[keyof typeof ANALYTICS_EVENTS]
export type PerformanceTrace = typeof PERFORMANCE_TRACES[keyof typeof PERFORMANCE_TRACES]