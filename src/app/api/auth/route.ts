import { NextRequest, NextResponse } from 'next/server'
import { cookies } from 'next/headers'
import { createUserWithEmailAndPassword, signInWithEmailAndPassword, signOut } from 'firebase/auth'
import { doc, setDoc, getDoc } from 'firebase/firestore'
import { auth, db } from '@/lib/firebase'
import { createCustomToken, verifyIdToken } from '@/lib/firebase-admin'
import { z } from 'zod'

// Validation schemas
const registerSchema = z.object({
  email: z.string().email('Email inválido'),
  password: z.string().min(6, 'La contraseña debe tener al menos 6 caracteres'),
  displayName: z.string().min(2, 'El nombre debe tener al menos 2 caracteres'),
  island: z.enum(['tenerife', 'grancanaria', 'lanzarote', 'fuerteventura', 'lapalma', 'lagomera', 'elhierro']),
  activityType: z.enum(['running', 'cycling', 'hybrid']).default('running'),
})

const loginSchema = z.object({
  email: z.string().email('Email inválido'),
  password: z.string().min(1, 'La contraseña es requerida'),
})

// POST /api/auth - Handle authentication
export async function POST(request: NextRequest) {
  try {
    const { action, ...data } = await request.json()

    switch (action) {
      case 'register':
        return await handleRegister(data)
      case 'login':
        return await handleLogin(data)
      case 'logout':
        return await handleLogout()
      case 'refresh':
        return await handleRefresh(request)
      default:
        return NextResponse.json(
          { error: 'Acción no válida' },
          { status: 400 }
        )
    }
  } catch (error) {
    console.error('Auth API Error:', error)
    return NextResponse.json(
      { error: 'Error interno del servidor' },
      { status: 500 }
    )
  }
}

// Handle user registration
async function handleRegister(data: any) {
  try {
    const validatedData = registerSchema.parse(data)
    
    // Create user with Firebase Auth
    const userCredential = await createUserWithEmailAndPassword(
      auth,
      validatedData.email,
      validatedData.password
    )
    
    const user = userCredential.user
    
    // Create user profile in Firestore
    const userProfile = {
      uid: user.uid,
      email: validatedData.email,
      displayName: validatedData.displayName,
      island: validatedData.island,
      activityType: validatedData.activityType,
      level: 1,
      totalPoints: 0,
      totalDistance: 0,
      totalActivities: 0,
      territoriesConquered: 0,
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
      preferences: {
        notifications: true,
        privacy: 'public',
        units: 'metric',
      },
      stats: {
        weeklyDistance: 0,
        monthlyDistance: 0,
        averagePace: 0,
        bestTime: 0,
      }
    }
    
    await setDoc(doc(db, 'users', user.uid), userProfile)
    
    // Create custom token for session
    const customToken = await createCustomToken(user.uid)
    
    // Set secure cookie
    const cookieStore = cookies()
    cookieStore.set('trb-session', customToken, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'lax',
      maxAge: 60 * 60 * 24 * 7, // 7 days
      path: '/',
    })
    
    return NextResponse.json({
      success: true,
      user: {
        uid: user.uid,
        email: user.email,
        displayName: validatedData.displayName,
        island: validatedData.island,
        activityType: validatedData.activityType,
      }
    })
    
  } catch (error: any) {
    console.error('Registration error:', error)
    
    if (error.code === 'auth/email-already-in-use') {
      return NextResponse.json(
        { error: 'Este email ya está registrado' },
        { status: 400 }
      )
    }
    
    if (error.code === 'auth/weak-password') {
      return NextResponse.json(
        { error: 'La contraseña es muy débil' },
        { status: 400 }
      )
    }
    
    return NextResponse.json(
      { error: 'Error al crear la cuenta' },
      { status: 500 }
    )
  }
}

// Handle user login
async function handleLogin(data: any) {
  try {
    const validatedData = loginSchema.parse(data)
    
    // Sign in with Firebase Auth
    const userCredential = await signInWithEmailAndPassword(
      auth,
      validatedData.email,
      validatedData.password
    )
    
    const user = userCredential.user
    
    // Get user profile from Firestore
    const userDoc = await getDoc(doc(db, 'users', user.uid))
    
    if (!userDoc.exists()) {
      return NextResponse.json(
        { error: 'Perfil de usuario no encontrado' },
        { status: 404 }
      )
    }
    
    const userProfile = userDoc.data()
    
    // Update last login
    await setDoc(doc(db, 'users', user.uid), {
      ...userProfile,
      lastLoginAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    })
    
    // Create custom token for session
    const customToken = await createCustomToken(user.uid)
    
    // Set secure cookie
    const cookieStore = cookies()
    cookieStore.set('trb-session', customToken, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'lax',
      maxAge: 60 * 60 * 24 * 7, // 7 days
      path: '/',
    })
    
    return NextResponse.json({
      success: true,
      user: {
        uid: user.uid,
        email: user.email,
        displayName: userProfile.displayName,
        island: userProfile.island,
        activityType: userProfile.activityType,
        level: userProfile.level,
        totalPoints: userProfile.totalPoints,
      }
    })
    
  } catch (error: any) {
    console.error('Login error:', error)
    
    if (error.code === 'auth/user-not-found' || error.code === 'auth/wrong-password') {
      return NextResponse.json(
        { error: 'Email o contraseña incorrectos' },
        { status: 401 }
      )
    }
    
    if (error.code === 'auth/too-many-requests') {
      return NextResponse.json(
        { error: 'Demasiados intentos fallidos. Inténtalo más tarde' },
        { status: 429 }
      )
    }
    
    return NextResponse.json(
      { error: 'Error al iniciar sesión' },
      { status: 500 }
    )
  }
}

// Handle user logout
async function handleLogout() {
  try {
    await signOut(auth)
    
    // Clear session cookie
    const cookieStore = cookies()
    cookieStore.delete('trb-session')
    
    return NextResponse.json({ success: true })
    
  } catch (error) {
    console.error('Logout error:', error)
    return NextResponse.json(
      { error: 'Error al cerrar sesión' },
      { status: 500 }
    )
  }
}

// Handle token refresh
async function handleRefresh(request: NextRequest) {
  try {
    const cookieStore = cookies()
    const sessionToken = cookieStore.get('trb-session')?.value
    
    if (!sessionToken) {
      return NextResponse.json(
        { error: 'No hay sesión activa' },
        { status: 401 }
      )
    }
    
    // Verify the current token
    const decodedToken = await verifyIdToken(sessionToken)
    
    // Get updated user profile
    const userDoc = await getDoc(doc(db, 'users', decodedToken.uid))
    
    if (!userDoc.exists()) {
      return NextResponse.json(
        { error: 'Usuario no encontrado' },
        { status: 404 }
      )
    }
    
    const userProfile = userDoc.data()
    
    // Create new custom token
    const newCustomToken = await createCustomToken(decodedToken.uid)
    
    // Update session cookie
    cookieStore.set('trb-session', newCustomToken, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'lax',
      maxAge: 60 * 60 * 24 * 7, // 7 days
      path: '/',
    })
    
    return NextResponse.json({
      success: true,
      user: {
        uid: decodedToken.uid,
        email: userProfile.email,
        displayName: userProfile.displayName,
        island: userProfile.island,
        activityType: userProfile.activityType,
        level: userProfile.level,
        totalPoints: userProfile.totalPoints,
      }
    })
    
  } catch (error) {
    console.error('Token refresh error:', error)
    
    // Clear invalid session
    const cookieStore = cookies()
    cookieStore.delete('trb-session')
    
    return NextResponse.json(
      { error: 'Sesión expirada' },
      { status: 401 }
    )
  }
}

// GET /api/auth - Get current user
export async function GET(request: NextRequest) {
  try {
    const cookieStore = cookies()
    const sessionToken = cookieStore.get('trb-session')?.value
    
    if (!sessionToken) {
      return NextResponse.json(
        { error: 'No hay sesión activa' },
        { status: 401 }
      )
    }
    
    // Verify token
    const decodedToken = await verifyIdToken(sessionToken)
    
    // Get user profile
    const userDoc = await getDoc(doc(db, 'users', decodedToken.uid))
    
    if (!userDoc.exists()) {
      return NextResponse.json(
        { error: 'Usuario no encontrado' },
        { status: 404 }
      )
    }
    
    const userProfile = userDoc.data()
    
    return NextResponse.json({
      user: {
        uid: decodedToken.uid,
        email: userProfile.email,
        displayName: userProfile.displayName,
        island: userProfile.island,
        activityType: userProfile.activityType,
        level: userProfile.level,
        totalPoints: userProfile.totalPoints,
        territoriesConquered: userProfile.territoriesConquered,
        stats: userProfile.stats,
        preferences: userProfile.preferences,
      }
    })
    
  } catch (error) {
    console.error('Get user error:', error)
    return NextResponse.json(
      { error: 'Error al obtener usuario' },
      { status: 500 }
    )
  }
}