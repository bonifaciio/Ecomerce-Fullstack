# 🎬 GUÍA PRÁCTICA DE DEMOSTRACIÓN

## Requisitos Previos
- Backend Django corriendo: `http://0.0.0.0:8000`
- Frontend React corriendo: `http://localhost:5174`
- Navegador con DevTools abierto (F12)

---

## 📋 CHECKLIST DE DEMOSTRACIÓN

### ✅ 1. ENDPOINTS API FUNCIONALES

#### Verificar en Terminal (sin cerrar servidores):
```bash
# Test 1: Listar productos
curl "http://0.0.0.0:8000/api/productos/"
# Debe retornar array de 3 productos con imágenes

# Test 2: Listar categorías  
curl "http://0.0.0.0:8000/api/categorias/"
# Debe retornar array de categorías

# Test 3: Productos por categoría (Ropa = id 2)
curl "http://0.0.0.0:8000/api/categorias/2/productos/"
# Debe retornar 3 productos de ropa

# Test 4: Carrito inicial (vacío)
curl "http://0.0.0.0:8000/api/carrito/"
# Debe retornar {"items": [], "total": "0.00"}

# Test 5: Agregar producto al carrito
curl -X POST "http://0.0.0.0:8000/api/carrito/add/" \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "cantidad": 2}'
# Debe retornar {"ok": true, ...}
```

---

### ✅ 2. CARRITO CON REACT QUERY

#### En Navegador (http://localhost:5174):

**2.1 - Agregar Producto (Optimistic Update)**
```
1. Hacer scroll hasta ver un producto
2. Click "Agregar al carrito"
3. ⚡ Observar: El carrito se actualiza INMEDIATAMENTE (sin esperar servidor)
4. Abrir DevTools → Network → ver POST /api/carrito/add/
5. Confirmar que la respuesta llega después de la UI actualizada
6. ✅ Esto es Optimistic Update
```

**2.2 - Carrito Page Completo**
```
1. Click en ícono carrito (arriba a la derecha)
2. Ver lista de productos con:
   - Imagen del producto
   - Nombre clickeable (activa prefetch)
   - Precio unitario
   - Cantidad con botones +/-
   - Subtotal
   - Botón eliminar (X)
   - Total al final
3. ✅ Verificar que todo está implementado
```

**2.3 - Incrementar Cantidad**
```
1. En CartPage, buscar un producto
2. Click botón [+]
3. ⚡ Cantidad aumenta INSTANTÁNEAMENTE
4. Observar DevTools → Red tab → PUT /api/carrito/update/1/
5. Total se recalcula sin delay
6. ✅ Esto es actualización en tiempo real
```

**2.4 - Disminuir Cantidad**
```
1. Click botón [−]
2. Cantidad decrece
3. Si cantidad llega a 0, debe eliminarse automáticamente
4. Total recalculado
5. ✅ Validación de cantidad mínima funcionando
```

**2.5 - Eliminar Producto**
```
1. Click icono de basura [X]
2. ⚡ Producto desaparece INSTANTÁNEAMENTE
3. Total recalculado
4. DevTools → Network → DELETE /api/carrito/remove/1/
5. Si fallaría (simular offline), el producto vuelve automáticamente
6. ✅ Esto es Rollback ante errores
```

---

### ✅ 3. VISTA CATEGORÍAS

#### En Navegador:

**3.1 - Navegar a Categorías**
```
1. Ir a http://localhost:5174 (Home)
2. En navbar, buscar enlace "Categorías" o similar
3. Debe mostrar 6+ tarjetas de categorías
4. Cada una con imagen representativa (Unsplash)
5. ✅ Todas las categorías listadas
```

**3.2 - Prefetch en Hover**
```
1. Estar en página Categorías
2. Pasar mouse sobre una categoría
3. Abrir DevTools → Network
4. Buscar GET request a /api/categorias/{id}/productos/
5. Notar que el request ocurre en el HOVER (antes de click)
6. ✅ Prefetch funcionando
```

**3.3 - Click en Categoría**
```
1. Click en una categoría (ej: "Ropa")
2. Navega a /categoria/2
3. Debe mostrar solo productos de esa categoría
4. URL contiene el categoriaId
5. Botón "Volver a categorías" para regreso
6. ✅ Filtrado real del backend
```

---

### ✅ 4. PRODUCTOS POR CATEGORÍA

#### En Navegador:

**4.1 - Filtrado de Categoría**
```
1. En ProductsByCategory (después de click en categoría)
2. Verificar que solo muestra productos de esa categoría
3. Si es "Ropa", deben verse: Camiseta, Falda, Sudadera
4. Si es otra categoría, debe estar vacía (o con otros productos si existen)
5. ✅ Consulta real al backend: GET /api/categorias/{id}/productos/
```

**4.2 - Interacción con Productos**
```
1. En grilla de productos por categoría
2. Pasar mouse sobre uno
3. Debería cambiar elevación/sombra (efecto hover)
4. DevTools → Network → prefetch debe haber ocurrido
5. Click en producto abre detalle
6. ✅ Interacción fluida
```

---

### ✅ 5. PREFETCH DE DATOS

#### En Navegador (DevTools → Network abierto):

**5.1 - Prefetch en CartPage**
```
1. Ir a CartPage (carrito)
2. Pasar mouse sobre nombre de un producto
3. Observe en Network tab:
   - Aparece GET /api/productos/{id}/ ANTES de hacer click
   - Esto ocurre sin recargar página
4. Click en nombre: navega INSTANTÁNEAMENTE (data ya en cache)
5. ✅ Prefetch funcionando
```

**5.2 - Prefetch en Categorías**
```
1. Ir a página Categorías
2. Pasar mouse sobre una tarjeta de categoría
3. Network tab: GET /api/categorias/{id}/productos/ aparece
4. Click en categoría: transición sin delay
5. ✅ Datos prefetched en caché
```

**5.3 - Prefetch en Home**
```
1. Ir a Home
2. Pasar mouse sobre un producto
3. Network: GET /api/productos/{id}/ (prefetch)
4. Click abre ProductDetail instantáneamente
5. ✅ Cache caliente
```

---

### ✅ 6. VALIDACIONES DE STOCK

#### En Terminal/API:

**6.1 - Validar Stock en Agregar**
```bash
# Producto 1 tiene stock 30
# Intentar agregar 50
curl -X POST "http://0.0.0.0:8000/api/carrito/add/" \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "cantidad": 50}'

# Respuesta esperada:
# {"error": "Stock insuficiente. Disponible: 30"}
# ✅ Validación funcionando
```

**6.2 - Validar Stock en Actualizar**
```bash
# Intentar cambiar a 100
curl -X PUT "http://0.0.0.0:8000/api/carrito/update/1/" \
  -H "Content-Type: application/json" \
  -d '{"cantidad": 100}'

# Debe rechazar si stock < 100
# ✅ Backend valida
```

---

### ✅ 7. IMÁGENES DINÁMICAS

#### En Navegador:

**7.1 - Home con Imágenes**
```
1. Ir a http://localhost:5174
2. Debe mostrar productos con imágenes de ropa (Unsplash)
3. Imágenes: Camiseta, Falda, Sudadera
4. No deben ser placeholders
5. ✅ Imágenes reales cargando
```

**7.2 - Carrito con Imágenes**
```
1. Agregar producto al carrito
2. Ir a CartPage
3. Cada item debe mostrar su imagen
4. Imágenes visibles y correctas
5. ✅ Imágenes renderizando
```

**7.3 - Categorías con Imágenes**
```
1. Ir a Categorías
2. Cada categoría debe tener imagen representativa
3. Imágenes de Unsplash por tipo de ropa
4. ✅ Mapeo de imágenes funcionando
```

---

## 🔍 VERIFICACIÓN DE CÓDIGO

### Frontend (Abrir en Editor VS Code):

**1. Verificar React Query en CartPage.jsx**
```
Abrir: frontend/src/pages/CartPage.jsx

Buscar:
- useUpdateCarritoItem() - ✅ Debe estar
- handleUpdateQuantity() - ✅ Debe estar
- updateMutation.mutateAsync() - ✅ Debe llamarse
- prefetchProductDetail - ✅ Prefetch en hover
```

**2. Verificar usePrefetch en useQueries.js**
```
Abrir: frontend/src/hooks/useQueries.js

Buscar:
- export function usePrefetch() - ✅ Debe existir
- prefetchProductDetail(id) - ✅ Debe prefetchear
- prefetchProductosPorCategoria(catId) - ✅ Debe prefetchear
```

**3. Verificar Categorias.jsx**
```
Abrir: frontend/src/pages/Categorias.jsx

Buscar:
- useCategorias() hook - ✅ Fetches API
- usePrefetch() - ✅ Activa prefetch
- categoryImages map - ✅ Imágenes por tipo
- handleCardMouseEnter - ✅ Prefetch en hover
```

### Backend (Abrir en Editor):

**1. Verificar Endpoints en views.py**
```
Abrir: EcomerceDAE/tienda/views.py

Buscar:
- def api_carrito_get() línea ~187 - ✅ Debe existir
- def api_carrito_add() línea ~234 - ✅ Con validaciones
- def api_carrito_update() línea ~284 - ✅ Con stock check
- def api_carrito_remove() línea ~326 - ✅ Para eliminar
```

**2. Verificar URLs en urls.py**
```
Abrir: EcomerceDAE/ecommerce/urls.py

Buscar todas las rutas API:
- path('api/carrito/', views.api_carrito_get) - ✅
- path('api/carrito/add/', views.api_carrito_add) - ✅
- path('api/carrito/update/<id>/', views.api_carrito_update) - ✅
- path('api/carrito/remove/<id>/', views.api_carrito_remove) - ✅
```

---

## 🎥 SCRIPT DE DEMOSTRACIÓN RÁPIDA (5 min)

```
⏱️ 0:00 - Mostrar Backend corriendo
  $ python manage.py runserver 0.0.0.0:8000
  ✅ Verificar que responde

⏱️ 0:30 - Mostrar Frontend corriendo
  $ npm run dev
  ✅ Verificar que levanta en :5174

⏱️ 1:00 - Ir a Home
  http://localhost:5174
  ✅ Ver 3 productos con imágenes de ropa

⏱️ 1:30 - Ir a Categorías
  Click en nav "Categorías"
  ✅ Ver todas las categorías

⏱️ 2:00 - Pasar mouse sobre categoría (DevTools abierto)
  ✅ Ver prefetch request en Network

⏱️ 2:15 - Click en categoría "Ropa"
  ✅ Navega y muestra 3 productos de ropa

⏱️ 2:45 - Agregar producto al carrito
  Click [+ Agregar] en cualquier producto
  ✅ Observar actualización instantánea (Optimistic)

⏱️ 3:15 - Ir a Carrito
  Click en icono carrito
  ✅ Ver producto con imagen, cantidad, total

⏱️ 3:45 - Incrementar cantidad
  Click [+]
  ✅ Cantidad aumenta, total recalcula

⏱️ 4:15 - Pasar mouse sobre nombre de producto
  ✅ Ver prefetch en Network tab

⏱️ 4:45 - Click eliminar (X)
  ✅ Producto desaparece, total recalcula

✅ DEMOSTRACIÓN COMPLETA - Todos los requisitos evidenciados
```

---

## 🐛 TROUBLESHOOTING

### Si Backend no responde:
```bash
# Verificar Puerto
lsof -i :8000

# Matar proceso anterior
pkill -f "python manage.py runserver"

# Reiniciar
cd EcomerceDAE
python manage.py runserver 0.0.0.0:8000
```

### Si Frontend no carga:
```bash
# Limpiar cache npm
rm -rf node_modules package-lock.json

# Instalar dependencias
npm install

# Reiniciar dev server
npm run dev
```

### Si Carrito no sincroniza:
```bash
# Limpiar sesión Django
# En Django shell:
python manage.py shell
>>> from django.core.cache import cache
>>> cache.clear()
>>> quit()

# Refresh el navegador
```

---

## ✅ CHECKLIST FINAL DE ENTREGA

- [ ] Backend corriendo en http://0.0.0.0:8000
- [ ] Frontend corriendo en http://localhost:5174
- [ ] Productos visibles con imágenes en Home
- [ ] Categorías listadas y navegables
- [ ] Carrito agrega productos con optimistic update
- [ ] Carrito incrementa/disminuye cantidades
- [ ] Carrito elimina productos
- [ ] Prefetch visible en Network tab al pasar mouse
- [ ] Validaciones de stock funcionando
- [ ] Total de carrito se recalcula
- [ ] Rollback funciona en errores
- [ ] ProductsByCategory filtra correctamente
- [ ] React Query maneja estado correctamente

**Si todos los checkboxes están marcados ✅ = EVALUACIÓN LISTA**

---

*Documento de demostración - 24 de noviembre de 2025*
