# 🚀 Guía Rápida - OtakuStyle Ecomerce

## Inicio Rápido

### 1. Iniciar Backend

```bash
cd /home/bonifacio/Ecomerce/EcomerceDAE
source .venv/bin/activate
python manage.py runserver 0.0.0.0:8000
```

El backend estará en: `http://127.0.0.1:8000`

### 2. Iniciar Frontend

```bash
cd /home/bonifacio/Ecomerce/frontend
npm run dev
```

El frontend estará en: `http://localhost:5173` (o `http://localhost:5174` si 5173 está ocupado)

### 3. Acceder a la App

Abre tu navegador en: **http://localhost:5173** (o el puerto que asigne npm)

---

## 🎯 Flujo de Usuario

### 1. Home Page
- ✨ Hero section con título kawaii
- 🔍 Búsqueda de productos
- 📂 Filtro por categoría
- 🎨 Grilla de productos destacados

### 2. Navegación

**Navbar:**
- 👘 **OtakuStyle** (logo) → Vuelve a Home
- 🛍️ **Productos** → Home
- 🏷️ **Categorías** → Ver todas las categorías
- 🛒 **Carrito** → Ver items en carrito

### 3. Ver Producto

**En Home:**
1. Pasa mouse sobre producto → **Prefetch del detalle**
2. Click en imagen o nombre → Va a `/producto/{id}`
3. En detalle:
   - Ver descripción completa
   - Ver stock disponible
   - Click "Agregar al carrito" → Optimistic update

### 4. Explorar Categorías

**Ir a Categorías:**
1. Click en "🏷️ Categorías" en navbar
2. Ver grid de categorías
3. Pasa mouse → **Prefetch de productos**
4. Click en categoría → Va a `/categoria/{id}`
5. Ve todos los productos de esa categoría

### 5. Carrito

**Ir al Carrito:**
1. Click en "🛒 Carrito" en navbar
2. Ver todos los items:
   - Nombre, precio, stock
   - Cantidad actual
   - Subtotal por item
3. **Acciones:**
   - ➕ Incrementar cantidad
   - ➖ Decrementar cantidad
   - 🗑️ Eliminar item
4. **Resumen:**
   - Total calculado automáticamente
   - Botón "Proceder al pago" (deshabilitado si carrito vacío)
   - Botón "Seguir comprando"

---

## ⚡ Características Especiales

### 🎨 Optimistic Updates en Carrito

Cuando agregas un producto:
1. UI se actualiza **inmediatamente** (sin esperar al server)
2. Si el servidor falla (ej: sin stock), **revierte automáticamente**
3. Se muestra mensaje de error si falla

```
Usuario clicks "Agregar"
       ↓
[INMEDIATO] UI se actualiza
       ↓
[EN BACKGROUND] Envía al servidor
       ↓
Si éxito: carrito sincronizado
Si error: UI revierte al estado anterior + mostrar error
```

### 🚀 Prefetch en Hover

Al pasar el mouse:
- ProductCard → Prefetchea detalle del producto
- CategoryCard → Prefetchea productos de esa categoría

Esto hace que al hacer click, **la página carga casi instantáneamente** ⚡

### 💾 Cache Inteligente

- Productos: Cacheados 5 minutos
- Categorías: Cacheados 30 minutos
- Carrito: Cacheado 1 minuto (se resincroniza rápido)

---

## 🔍 Búsqueda y Filtros

### Por Nombre
1. En Home, escribe en la barra de búsqueda
2. Automáticamente filtra productos

### Por Categoría
1. En Home, selecciona categoría en dropdown
2. Automáticamente filtra productos
3. O ve a 🏷️ Categorías y haz click

### Combinado
- Puedes buscar por nombre Y filtrar por categoría al mismo tiempo

---

## 🛒 Ejemplos de Uso

### Ejemplo 1: Buscar un producto específico

```
1. Home → escribe "Top" en búsqueda
2. Automáticamente muestra Tops
3. Pasa mouse sobre uno → prefetch del detalle
4. Click → va a detalles
5. Click "Agregar" → optimistic update
6. Confirma agregado con mensaje ✓
```

### Ejemplo 2: Explorar una categoría

```
1. Click en navbar → 🏷️ Categorías
2. Ve todas las categorías
3. Pasa mouse sobre "Tops" → prefetch
4. Click en "Tops" → ve todos los tops
5. Selecciona varios → agrega a carrito
6. Carrito se actualiza en real-time
```

### Ejemplo 3: Modificar carrito

```
1. Carrito tiene 2 items
2. Cambias cantidad a 3 → optimistic update
3. Si la actualización falla → revierte a 2
4. Si éxito → total se recalcula
5. Puedes eliminar item → se quita inmediatamente
```

---

## 📱 Responsive Design

- **Desktop**: Grid 4-5 columnas
- **Tablet**: Grid 2-3 columnas
- **Mobile**: Grid 1-2 columnas

Todo se adapta automáticamente al tamaño de pantalla.

---

## 🔧 API Endpoints (Para Referencia)

### Lectura

```
GET /api/productos/               # Lista con ?q=buscar&categoria=id
GET /api/productos/{id}/          # Detalle
GET /api/categorias/              # Lista categorías
GET /api/categorias/{id}/productos/  # Productos de categoría
GET /api/carrito/                 # Carrito actual
```

### Escritura (Carrito)

```
POST /api/carrito/add/            # {"product_id": 5, "cantidad": 1}
PUT /api/carrito/update/{id}/     # {"cantidad": 3}
DELETE /api/carrito/remove/{id}/  # Elimina producto
```

---

## 🐛 Troubleshooting

### Frontend no se conecta a Backend
- Verifica que Django esté corriendo: `http://127.0.0.1:8000`
- Verifica que el puerto del frontend es correcto
- Revisa la consola del navegador (F12) para errores CORS

### Carrito no guarda items
- Refresca la página (¿se guardan?)
- Si no, Django no está corriendo
- Verifica logs en terminal de Django

### Prefetch no funciona
- Normal, es un feature de caché en background
- Verifica en DevTools → Network (verás requests anticipados)

### Búsqueda no filtra
- Escribe el nombre del producto exacto o parte de él
- Insensible a mayúsculas
- Busca en nombre del producto

---

## 💡 Tips

✅ **Pasa mouse sobre productos** → Prefetchea automáticamente
✅ **Prueba con cantidad alta** → Stock validation funciona
✅ **Cierra la app y reabre** → Carrito se restaura (es session)
✅ **Uso mobile** → Todo es responsive
✅ **Abre DevTools (F12)** → Verás requests de React Query

---

## 📊 Stack Usado

| Componente | Tecnología |
|-----------|-----------|
| Backend | Django 5.2.8 |
| Frontend | React 18.2 + Vite |
| State Management | React Query v5.28.0 |
| Routing | React Router 6 |
| Styling | CSS3 (gradientes) |
| Base de datos | SQLite |

---

## 🎉 ¡Listo!

Tu ecomerce está completamente funcional con:
- ✅ React Query v5
- ✅ Optimistic updates
- ✅ Prefetch en hover
- ✅ Validación de stock
- ✅ Carrito sesionado
- ✅ Diseño Kawaii/OtakuStyle
- ✅ Responsive
- ✅ API robusta

**¡A disfrutar! 👘✨**
