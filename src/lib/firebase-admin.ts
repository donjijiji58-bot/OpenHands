import { initializeApp, getApps, cert, ServiceAccount } from 'firebase-admin/app'
import { getAuth } from 'firebase-admin/auth'
import { getFirestore } from 'firebase-admin/firestore'
import { getStorage } from 'firebase-admin/storage'
import { getDatabase } from 'firebase-admin/database'

// Firebase Admin configuration
const serviceAccount: ServiceAccount = {
  projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID!,
  clientEmail: process.env.FIREBASE_ADMIN_CLIENT_EMAIL!,
  privateKey: process.env.FIREBASE_ADMIN_PRIVATE_KEY?.replace(/\\n/g, '\n')!,
}

// Validate required environment variables
const requiredEnvVars = [
  'NEXT_PUBLIC_FIREBASE_PROJECT_ID',
  'FIREBASE_ADMIN_CLIENT_EMAIL',
  'FIREBASE_ADMIN_PRIVATE_KEY',
]

for (const envVar of requiredEnvVars) {
  if (!process.env[envVar]) {
    throw new Error(`Missing required environment variable: ${envVar}`)
  }
}

// Initialize Firebase Admin
let adminApp
if (getApps().length === 0) {
  adminApp = initializeApp({
    credential: cert(serviceAccount),
    databaseURL: process.env.FIREBASE_DATABASE_URL,
    storageBucket: process.env.NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET,
  })
} else {
  adminApp = getApps()[0]
}

// Initialize Firebase Admin services
export const adminAuth = getAuth(adminApp)
export const adminDb = getFirestore(adminApp)
export const adminStorage = getStorage(adminApp)
export const adminRealtimeDb = getDatabase(adminApp)

// Helper functions for common operations

/**
 * Create a custom token for a user
 */
export async function createCustomToken(uid: string, additionalClaims?: object) {
  try {
    return await adminAuth.createCustomToken(uid, additionalClaims)
  } catch (error) {
    console.error('Error creating custom token:', error)
    throw new Error('Failed to create custom token')
  }
}

/**
 * Verify an ID token
 */
export async function verifyIdToken(idToken: string) {
  try {
    return await adminAuth.verifyIdToken(idToken)
  } catch (error) {
    console.error('Error verifying ID token:', error)
    throw new Error('Invalid or expired token')
  }
}

/**
 * Get user by UID
 */
export async function getUserByUid(uid: string) {
  try {
    return await adminAuth.getUser(uid)
  } catch (error) {
    console.error('Error getting user:', error)
    throw new Error('User not found')
  }
}

/**
 * Get user by email
 */
export async function getUserByEmail(email: string) {
  try {
    return await adminAuth.getUserByEmail(email)
  } catch (error) {
    console.error('Error getting user by email:', error)
    throw new Error('User not found')
  }
}

/**
 * Update user claims (for roles, permissions, etc.)
 */
export async function setCustomUserClaims(uid: string, customClaims: object) {
  try {
    await adminAuth.setCustomUserClaims(uid, customClaims)
  } catch (error) {
    console.error('Error setting custom claims:', error)
    throw new Error('Failed to update user claims')
  }
}

/**
 * Delete a user
 */
export async function deleteUser(uid: string) {
  try {
    await adminAuth.deleteUser(uid)
  } catch (error) {
    console.error('Error deleting user:', error)
    throw new Error('Failed to delete user')
  }
}

/**
 * Create a user with email and password
 */
export async function createUser(userData: {
  email: string
  password: string
  displayName?: string
  photoURL?: string
  emailVerified?: boolean
  disabled?: boolean
}) {
  try {
    return await adminAuth.createUser(userData)
  } catch (error) {
    console.error('Error creating user:', error)
    throw new Error('Failed to create user')
  }
}

/**
 * Update user data
 */
export async function updateUser(uid: string, userData: {
  email?: string
  displayName?: string
  photoURL?: string
  emailVerified?: boolean
  disabled?: boolean
}) {
  try {
    return await adminAuth.updateUser(uid, userData)
  } catch (error) {
    console.error('Error updating user:', error)
    throw new Error('Failed to update user')
  }
}

/**
 * Send password reset email
 */
export async function generatePasswordResetLink(email: string) {
  try {
    return await adminAuth.generatePasswordResetLink(email)
  } catch (error) {
    console.error('Error generating password reset link:', error)
    throw new Error('Failed to generate password reset link')
  }
}

/**
 * Send email verification link
 */
export async function generateEmailVerificationLink(email: string) {
  try {
    return await adminAuth.generateEmailVerificationLink(email)
  } catch (error) {
    console.error('Error generating email verification link:', error)
    throw new Error('Failed to generate email verification link')
  }
}

/**
 * List all users (paginated)
 */
export async function listUsers(maxResults = 1000, pageToken?: string) {
  try {
    return await adminAuth.listUsers(maxResults, pageToken)
  } catch (error) {
    console.error('Error listing users:', error)
    throw new Error('Failed to list users')
  }
}

/**
 * Batch get users
 */
export async function getUsers(identifiers: Array<{ uid: string } | { email: string }>) {
  try {
    return await adminAuth.getUsers(identifiers)
  } catch (error) {
    console.error('Error getting users:', error)
    throw new Error('Failed to get users')
  }
}

// Firestore helper functions

/**
 * Get document by path
 */
export async function getDocument(path: string) {
  try {
    const doc = await adminDb.doc(path).get()
    return doc.exists ? { id: doc.id, ...doc.data() } : null
  } catch (error) {
    console.error('Error getting document:', error)
    throw new Error('Failed to get document')
  }
}

/**
 * Set document data
 */
export async function setDocument(path: string, data: any, merge = false) {
  try {
    await adminDb.doc(path).set(data, { merge })
  } catch (error) {
    console.error('Error setting document:', error)
    throw new Error('Failed to set document')
  }
}

/**
 * Update document data
 */
export async function updateDocument(path: string, data: any) {
  try {
    await adminDb.doc(path).update(data)
  } catch (error) {
    console.error('Error updating document:', error)
    throw new Error('Failed to update document')
  }
}

/**
 * Delete document
 */
export async function deleteDocument(path: string) {
  try {
    await adminDb.doc(path).delete()
  } catch (error) {
    console.error('Error deleting document:', error)
    throw new Error('Failed to delete document')
  }
}

/**
 * Get collection documents
 */
export async function getCollection(path: string, limit?: number) {
  try {
    let query = adminDb.collection(path)
    if (limit) {
      query = query.limit(limit)
    }
    const snapshot = await query.get()
    return snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }))
  } catch (error) {
    console.error('Error getting collection:', error)
    throw new Error('Failed to get collection')
  }
}

/**
 * Query collection with filters
 */
export async function queryCollection(
  path: string,
  filters: Array<{ field: string; operator: any; value: any }>,
  orderBy?: { field: string; direction: 'asc' | 'desc' },
  limit?: number
) {
  try {
    let query: any = adminDb.collection(path)
    
    // Apply filters
    filters.forEach(filter => {
      query = query.where(filter.field, filter.operator, filter.value)
    })
    
    // Apply ordering
    if (orderBy) {
      query = query.orderBy(orderBy.field, orderBy.direction)
    }
    
    // Apply limit
    if (limit) {
      query = query.limit(limit)
    }
    
    const snapshot = await query.get()
    return snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }))
  } catch (error) {
    console.error('Error querying collection:', error)
    throw new Error('Failed to query collection')
  }
}

/**
 * Batch write operations
 */
export async function batchWrite(operations: Array<{
  type: 'set' | 'update' | 'delete'
  path: string
  data?: any
  merge?: boolean
}>) {
  try {
    const batch = adminDb.batch()
    
    operations.forEach(op => {
      const docRef = adminDb.doc(op.path)
      
      switch (op.type) {
        case 'set':
          batch.set(docRef, op.data, { merge: op.merge || false })
          break
        case 'update':
          batch.update(docRef, op.data)
          break
        case 'delete':
          batch.delete(docRef)
          break
      }
    })
    
    await batch.commit()
  } catch (error) {
    console.error('Error in batch write:', error)
    throw new Error('Failed to execute batch write')
  }
}

// Storage helper functions

/**
 * Upload file to storage
 */
export async function uploadFile(
  filePath: string,
  buffer: Buffer,
  metadata?: { contentType?: string; customMetadata?: Record<string, string> }
) {
  try {
    const bucket = adminStorage.bucket()
    const file = bucket.file(filePath)
    
    await file.save(buffer, {
      metadata: metadata,
      resumable: false,
    })
    
    // Make file publicly readable
    await file.makePublic()
    
    return `https://storage.googleapis.com/${bucket.name}/${filePath}`
  } catch (error) {
    console.error('Error uploading file:', error)
    throw new Error('Failed to upload file')
  }
}

/**
 * Delete file from storage
 */
export async function deleteFile(filePath: string) {
  try {
    const bucket = adminStorage.bucket()
    await bucket.file(filePath).delete()
  } catch (error) {
    console.error('Error deleting file:', error)
    throw new Error('Failed to delete file')
  }
}

/**
 * Get file download URL
 */
export async function getFileDownloadURL(filePath: string) {
  try {
    const bucket = adminStorage.bucket()
    const file = bucket.file(filePath)
    const [url] = await file.getSignedUrl({
      action: 'read',
      expires: Date.now() + 15 * 60 * 1000, // 15 minutes
    })
    return url
  } catch (error) {
    console.error('Error getting download URL:', error)
    throw new Error('Failed to get download URL')
  }
}

// Realtime Database helper functions

/**
 * Set data in Realtime Database
 */
export async function setRealtimeData(path: string, data: any) {
  try {
    await adminRealtimeDb.ref(path).set(data)
  } catch (error) {
    console.error('Error setting realtime data:', error)
    throw new Error('Failed to set realtime data')
  }
}

/**
 * Update data in Realtime Database
 */
export async function updateRealtimeData(path: string, data: any) {
  try {
    await adminRealtimeDb.ref(path).update(data)
  } catch (error) {
    console.error('Error updating realtime data:', error)
    throw new Error('Failed to update realtime data')
  }
}

/**
 * Get data from Realtime Database
 */
export async function getRealtimeData(path: string) {
  try {
    const snapshot = await adminRealtimeDb.ref(path).once('value')
    return snapshot.val()
  } catch (error) {
    console.error('Error getting realtime data:', error)
    throw new Error('Failed to get realtime data')
  }
}

/**
 * Delete data from Realtime Database
 */
export async function deleteRealtimeData(path: string) {
  try {
    await adminRealtimeDb.ref(path).remove()
  } catch (error) {
    console.error('Error deleting realtime data:', error)
    throw new Error('Failed to delete realtime data')
  }
}

// Utility functions

/**
 * Generate a secure random token
 */
export function generateSecureToken(length = 32): string {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
  let result = ''
  for (let i = 0; i < length; i++) {
    result += chars.charAt(Math.floor(Math.random() * chars.length))
  }
  return result
}

/**
 * Validate email format
 */
export function isValidEmail(email: string): boolean {
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
  return emailRegex.test(email)
}

/**
 * Sanitize user input
 */
export function sanitizeInput(input: string): string {
  return input.trim().replace(/[<>]/g, '')
}

/**
 * Generate user-friendly error message
 */
export function getAdminErrorMessage(error: any): string {
  if (error?.code) {
    switch (error.code) {
      case 'auth/user-not-found':
        return 'Usuario no encontrado'
      case 'auth/email-already-exists':
        return 'Este email ya está registrado'
      case 'auth/invalid-email':
        return 'Email inválido'
      case 'auth/weak-password':
        return 'La contraseña es muy débil'
      case 'permission-denied':
        return 'No tienes permisos para realizar esta acción'
      case 'not-found':
        return 'Recurso no encontrado'
      case 'already-exists':
        return 'El recurso ya existe'
      default:
        return error.message || 'Error desconocido'
    }
  }
  
  return error?.message || 'Ha ocurrido un error inesperado'
}

export default adminApp