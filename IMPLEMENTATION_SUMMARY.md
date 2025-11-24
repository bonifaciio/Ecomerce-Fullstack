# 🎌 OtakuStyle - Ecomerce completo con React Query v5

## ✨ Características Implementadas

### 🔥 Backend Django (Completo)

#### Endpoints API:
- **GET `/api/productos/`** - Lista todos los productos con búsqueda y filtro por categoría
- **GET `/api/productos/{id}/`** - Detalle de un producto específico
- **GET `/api/categorias/`** - Lista todas las categorías
- **GET `/api/categorias/{id}/productos/`** - Productos de una categoría específica
- **GET `/api/carrito/`** - Obtener carrito actual (sesión)
- **POST `/api/carrito/add/`** - Agregar producto al carrito con validación de stock
- **PUT `/api/carrito/update/{id}/`** - Actualizar cantidad de artículo
- **DELETE `/api/carrito/remove/{id}/`** - Eliminar artículo del carrito

#### Validaciones:
✅ Stock validation en agregar/actualizar cantidad
✅ Error handling con HTTP status codes
✅ Session-based cart management
✅ Manejo de cantidad en el carrito como diccionario {product_id: cantidad}

---

### 🚀 Frontend React 18.2 + Vite 4.5 + React Query v5

#### React Query Hooks (en `/src/hooks/useQueries.js`):
- **useProducts** - Fetch productos con búsqueda y categoría
- **useProductDetail** - Detalle de producto individual
- **useCategorias** - Lista de categorías
- **useProductosPorCategoria** - Productos filtrados por categoría
- **useCarrito** - Estado actual del carrito
- **useAddToCarrito** - Mutación para agregar (con optimistic updates)
- **useUpdateCarritoItem** - Mutación para actualizar cantidad (con rollback)
- **useRemoveFromCarrito** - Mutación para eliminar (con optimistic updates)
- **usePrefetch** - Prefetch de detalles y productos por categoría

#### Características de React Query v5:
✅ **Optimistic Updates**: UI se actualiza inmediatamente antes de la respuesta del servidor
✅ **Rollback en Error**: Si falla la operación, se restaura el estado anterior
✅ **Invalidación de Cache**: Después de mutaciones, se resincroniza con el servidor
✅ **Prefetch en Hover**: Al pasar el mouse, se precarga información
✅ **Stale Time & GC Time**: Configurado para 5 min (staleTime) y 30 min (gcTime)

---

### 🎨 Componentes React

#### Páginas:
- **Home** - Hero section + búsqueda + grilla de productos destacados
- **ProductPage** - Detalle de producto con stock y agregar a carrito
- **CartPage** - Carrito completo con cantidad, total y acciones
- **Categorias** - Grid de categorías con prefetch en hover
- **ProductsByCategory** - Productos filtrados de una categoría

#### Componentes:
- **ProductCard** - Tarjeta de producto con badge de stock, prefetch en hover
- **ProductList** - Grid de productos
- **ProductDetail** - Detalle expandido del producto
- **Cart** - Lista de items con incremento/decremento de cantidad

#### Vistas Mejoradas:
- Hero section con gradientes atractivos
- Navbar con logo "👘 OtakuStyle" y navegación
- Tarjetas de producto con badges
- Animaciones y transiciones suaves
- Footer personalizado
- Alertas de éxito/error
- Responsive design (mobile-first)

---

### 🎯 Gestión del Carrito

El carrito implementa:

1. **Lectura**: GET `/api/carrito/` → obtiene {items: [...], total, cantidad_items}
2. **Agregar**: POST `/api/carrito/add/` → valida stock, actualiza cantidad
3. **Actualizar**: PUT `/api/carrito/update/{id}/` → cambia cantidad o elimina si cantidad=0
4. **Eliminar**: DELETE `/api/carrito/remove/{id}/` → quita producto del carrito
5. **Optimistic Updates**: UI se actualiza inmediatamente
6. **Rollback**: Si hay error, vuelve al estado anterior
7. **Sincronización**: Después de éxito, invalida cache y recarga

#### Flujo de usuario:
1. Usuario navega a Home
2. Pasa mouse sobre producto → se prefetchea detalle
3. Click en "Agregar" → optimistic update en UI
4. Se envía POST a `/api/carrito/add/`
5. Si éxito: carrito se actualiza, se muestra mensaje
6. Si falla (sin stock): se revierte cambio, se muestra error
7. Usuario va a /carrito
8. Ve items, puede cambiar cantidades (con validación)
9. Puede eliminar items
10. Total se calcula automáticamente

---

### 📊 Gestión de Categorías

1. **Listar Categorías**: GET `/api/categorias/` → En página /categorias
2. **Prefetch en Hover**: Al pasar mouse sobre categoría, se prefetchean sus productos
3. **Filtrar por Categoría**: GET `/api/categorias/{id}/productos/` → En página /categoria/{id}
4. **Buscar**: Se puede filtrar productos por categoría en Home

---

### 🔄 Prefetch (QueryClient.prefetchQuery)

Se implementó en:
- **ProductCard**: Al hover, prefetchea detalle del producto
- **Categorias**: Al hover, prefetchea productos de esa categoría
- **ProductsByCategory**: Muestra productos ya cacheados

Esto hace que la navegación sea ultra rápida sin esperas.

---

### 📦 Instalaciones

```bash
# Backend
pip install django pillow

# Frontend
npm install
npm install @tanstack/react-query@^5.28.0
```

---

### 🚀 Ejecución

**Terminal 1 - Backend:**
```bash
cd /home/bonifacio/Ecomerce/EcomerceDAE
source .venv/bin/activate
python manage.py runserver 0.0.0.0:8000
```

**Terminal 2 - Frontend:**
```bash
cd /home/bonifacio/Ecomerce/frontend
npm run dev
```

Luego abre: `http://localhost:5173`

---

### 📋 Estructura de Archivos

```
/frontend/
├── src/
│   ├── hooks/
│   │   └── useQueries.js          ← Todos los hooks de React Query
│   ├── components/
│   │   ├── ProductCard.jsx
│   │   ├── ProductList.jsx
│   │   ├── ProductDetail.jsx
│   │   └── Cart.jsx
│   ├── pages/
│   │   ├── Home.jsx               ← Hero + búsqueda + grid
│   │   ├── ProductPage.jsx        ← Detalle de producto
│   │   ├── CartPage.jsx           ← Carrito
│   │   ├── Categorias.jsx         ← Grid de categorías
│   │   └── ProductsByCategory.jsx ← Productos por categoría
│   ├── App.jsx                    ← Layout con navbar
│   ├── main.jsx                   ← Entry point con QueryClientProvider
│   ├── styles.css                 ← Estilos CSS con gradientes
│   └── utils/
│       └── api.js                 ← Fetch utilities (puede optimizarse)

/backend/
├── tienda/
│   ├── models.py                  ← Producto + stock
│   ├── views.py                   ← API endpoints
│   └── urls.py                    ← Rutas API
├── ecommerce/
│   ├── settings.py                ← CSRF config, ALLOWED_HOSTS
│   └── urls.py                    ← URLs principales
└── manage.py
```

---

### 🎯 Características Kawaii/OtakuStyle

✨ **Colores**: Gradientes púrpura/azul (667eea → 764ba2)
✨ **Badges**: Emojis (⭐ para stock, 🛍️ para productos, etc)
✨ **Animaciones**: Hover effects con scale y shadow
✨ **Hero Section**: Con título "¡Nueva Colección Kawaii!"
✨ **Responsive**: Se adapta a mobile

---

### 🔒 Validaciones

✅ Stock validation: No permite agregar más de lo disponible
✅ CSRF protection: Configurado en Django settings
✅ Error handling: Mensajes claros al usuario
✅ Loading states: Spinners mientras se carga
✅ Empty states: Mensajes cuando no hay datos

---

### 💪 Stack Tecnológico

**Backend:**
- Django 5.2.8
- Python 3.x
- SQLite (local dev)
- Session-based authentication

**Frontend:**
- React 18.2.0
- Vite 4.5.14
- React Router 6.14.1
- React Query @tanstack/react-query v5.28.0
- CSS3 (gradientes, transiciones, grid)

**Proxy:**
- Vite proxy: `/api/*` → `http://127.0.0.1:8000`

---

### 🎉 Resultado Final

Un ecomerce completo, funcional y hermoso con:
- ✅ Backend API robusta con validaciones
- ✅ Frontend moderno con React Query v5
- ✅ Optimistic updates en tiempo real
- ✅ Prefetch para mejor UX
- ✅ Carrito completamente funcional
- ✅ Categorías con filtrado
- ✅ Diseño Kawaii/OtakuStyle atractivo
- ✅ Responsive en mobile y desktop

**Listo para extender con:**
- Checkout y pagos
- Autenticación real
- Historial de pedidos
- Wishlist
- Reviews y ratings
- Notificaciones en tiempo real
