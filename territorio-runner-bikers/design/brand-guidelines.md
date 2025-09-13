# TRB - Guía de Identidad Visual y Branding

## Identidad de Marca

### Nombre
**Territorio Runner Bikers (TRB)**

### Slogan
**"Conquista tu espacio, corre y pedalea Canarias"**

### Concepto Visual
Inspiración en la bandera de Canarias con elementos deportivos dinámicos que representen runners y ciclistas en acción sobre el paisaje canario.

## Paleta de Colores Oficial

### Colores Primarios
```css
/* Azul Principal - Inspirado en el azul de la bandera canaria */
--primary-blue: #0033A0;
--primary-blue-rgb: rgb(0, 51, 160);

/* Azul Secundario - Variante más clara */
--secondary-blue: #0057C2;
--secondary-blue-rgb: rgb(0, 87, 194);

/* Amarillo Principal - Inspirado en el amarillo de la bandera canaria */
--primary-yellow: #FFD700;
--primary-yellow-rgb: rgb(255, 215, 0);

/* Amarillo Secundario - Variante más intensa */
--secondary-yellow: #FFDC00;
--secondary-yellow-rgb: rgb(255, 220, 0);
```

### Colores Neutros
```css
/* Texto Principal */
--text-primary: #1A1A1A;
--text-primary-rgb: rgb(26, 26, 26);

/* Fondo Principal */
--background-primary: #FFFFFF;
--background-primary-rgb: rgb(255, 255, 255);

/* Gris Neutro para elementos secundarios */
--neutral-gray: #F2F2F2;
--neutral-gray-rgb: rgb(242, 242, 242);
```

### Colores de Estado (Gamificación)
```css
/* Territorio Conquistado */
--conquered-territory: rgba(0, 51, 160, 0.7);

/* Territorio Libre */
--free-territory: rgba(242, 242, 242, 0.5);

/* Territorio en Disputa */
--disputed-territory: rgba(255, 215, 0, 0.8);

/* Territorio Defendido */
--defended-territory: rgba(0, 87, 194, 0.9);

/* Éxito/Victoria */
--success-color: #28A745;

/* Advertencia */
--warning-color: #FFC107;

/* Error/Peligro */
--danger-color: #DC3545;
```

## Tipografía

### Fuente Principal - Títulos
**Montserrat**
- Peso: 400 (Regular), 600 (SemiBold), 700 (Bold)
- Uso: Títulos principales, navegación, botones importantes
- Características: Moderna, legible, deportiva

### Fuente Secundaria - Texto
**Roboto**
- Peso: 300 (Light), 400 (Regular), 500 (Medium)
- Uso: Texto de párrafos, descripciones, contenido general
- Características: Altamente legible, optimizada para pantallas móviles

### Jerarquía Tipográfica
```css
/* Título Principal */
.title-xl {
  font-family: 'Montserrat', sans-serif;
  font-weight: 700;
  font-size: 32px;
  line-height: 1.2;
  color: var(--text-primary);
}

/* Título Secundario */
.title-lg {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 24px;
  line-height: 1.3;
  color: var(--text-primary);
}

/* Subtítulo */
.title-md {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 18px;
  line-height: 1.4;
  color: var(--text-primary);
}

/* Texto Principal */
.body-lg {
  font-family: 'Roboto', sans-serif;
  font-weight: 400;
  font-size: 16px;
  line-height: 1.5;
  color: var(--text-primary);
}

/* Texto Secundario */
.body-md {
  font-family: 'Roboto', sans-serif;
  font-weight: 400;
  font-size: 14px;
  line-height: 1.5;
  color: var(--text-primary);
}

/* Texto Pequeño */
.body-sm {
  font-family: 'Roboto', sans-serif;
  font-weight: 300;
  font-size: 12px;
  line-height: 1.4;
  color: var(--text-primary);
}
```

## Iconografía y Elementos Visuales

### Estilo de Iconos
- **Estilo:** Outline con relleno opcional
- **Grosor de línea:** 2px
- **Esquinas:** Redondeadas (border-radius: 4px)
- **Tamaños estándar:** 16px, 24px, 32px, 48px

### Elementos Deportivos
- 🏃‍♂️ Runner en movimiento
- 🚴‍♀️ Ciclista en acción
- 🗺️ Mapa con territorios
- 🏆 Trofeos y logros
- ⚡ Elementos de velocidad y energía
- 🏝️ Elementos representativos de Canarias

### Elementos de Gamificación
- 👑 Coronas para líderes
- ⭐ Estrellas para puntuaciones
- 🛡️ Escudos para defensa territorial
- 🎯 Objetivos y misiones
- 📊 Gráficos de progreso

## Logo y Marca

### Concepto del Logo
El logo debe combinar:
1. **Elementos geográficos:** Silueta estilizada de las Islas Canarias
2. **Elementos deportivos:** Runner y ciclista en movimiento
3. **Elementos de conquista:** Corona o bandera
4. **Paleta de colores:** Azul y amarillo de la bandera canaria

### Variaciones del Logo
- **Logo principal:** Versión completa con texto
- **Logo símbolo:** Solo el ícono sin texto
- **Logo horizontal:** Para espacios anchos
- **Logo vertical:** Para espacios altos
- **Logo monocromático:** Para usos especiales

### Espaciado y Proporciones
- Área de protección mínima: 1.5x la altura del logo
- Tamaño mínimo: 24px de altura para digital
- Proporciones fijas: No distorsionar

## Aplicación en UI/UX

### Botones
```css
/* Botón Primario */
.btn-primary {
  background: var(--primary-blue);
  color: var(--background-primary);
  border-radius: 8px;
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
}

/* Botón Secundario */
.btn-secondary {
  background: var(--primary-yellow);
  color: var(--text-primary);
  border-radius: 8px;
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
}

/* Botón de Acción Flotante (FAB) */
.fab {
  background: var(--primary-blue);
  color: var(--background-primary);
  border-radius: 50%;
  box-shadow: 0 4px 12px rgba(0, 51, 160, 0.3);
}
```

### Tarjetas y Contenedores
```css
.card {
  background: var(--background-primary);
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border: 1px solid var(--neutral-gray);
}
```

### Estados de Interacción
- **Hover:** Opacidad 0.8
- **Active:** Escala 0.95
- **Focus:** Borde azul de 2px
- **Disabled:** Opacidad 0.5

## Animaciones y Transiciones

### Principios de Animación
- **Duración:** 200-300ms para micro-interacciones
- **Easing:** ease-out para entrada, ease-in para salida
- **Propósito:** Feedback visual, guía de atención, fluidez

### Efectos Especiales
- **Conquista territorial:** Animación de expansión con partículas
- **Logros desbloqueados:** Efecto de brillo y escala
- **Progreso:** Barras animadas con gradientes
- **Notificaciones:** Slide-in desde arriba

## Aplicación Móvil

### Navegación
- **Tab Bar:** 5 pestañas principales con iconos distintivos
- **Colores activos:** Azul primario para pestaña seleccionada
- **Indicadores:** Badges amarillos para notificaciones

### Mapa
- **Territorios conquistados:** Overlay azul semitransparente
- **Territorios libres:** Sin overlay, mapa base visible
- **Territorios en disputa:** Overlay amarillo pulsante
- **Rutas activas:** Línea azul gruesa con animación

### Gamificación Visual
- **Puntos:** Números grandes con efecto dorado
- **Niveles:** Barras de progreso con gradientes
- **Logros:** Badges circulares con iconos distintivos
- **Rankings:** Listas con colores de posición (oro, plata, bronce)

---

*Esta guía debe ser seguida consistentemente en todos los elementos visuales de la aplicación TRB para mantener una identidad de marca cohesiva y profesional.*