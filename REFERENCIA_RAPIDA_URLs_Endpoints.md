# 🔗 REFERENCIA RÁPIDA - URLs, Endpoints y Comandos

## 🌐 URLs de la Aplicación

### Frontend React
```
Base:              http://localhost:5174
Home:              http://localhost:5174/
Categorías:        http://localhost:5174/categorias
Carrito:           http://localhost:5174/carrito
Producto:          http://localhost:5174/producto/{id}
Por Categoría:     http://localhost:5174/categoria/{id}
Novedades:         http://localhost:5174/novedades
Más Vendidos:      http://localhost:5174/masvendidos
```

### Backend Django
```
Base:              http://0.0.0.0:8000
Listado HTML:      http://0.0.0.0:8000/
Carrito HTML:      http://0.0.0.0:8000/carrito/
Admin:             http://0.0.0.0:8000/admin/
```

---

## 📡 API Endpoints (JSON)

### Productos
```
GET  /api/productos/
     ├─ Query: ?q=búsqueda
     ├─ Query: ?categoria=2
     └─ Response: [{id, nombre, precio, imagen, stock, ...}]

GET  /api/productos/{id}/
     └─ Response: {id, nombre, descripcion, precio, imagen, ...}

GET  /api/categorias/
     └─ Response: [{id, nombre, descripcion, ...}]

GET  /api/categorias/{id}/productos/
     └─ Response: [{id, nombre, precio, ...}]
```

### Carrito (Requerido para Evaluación)
```
GET  /api/carrito/
     └─ Response: {items: [...], total: "XX.XX", cantidad_items: N}

POST /api/carrito/add/
     ├─ Body: {"product_id": 1, "cantidad": 2}
     └─ Response: {ok: true, mensaje: "...", cantidad_total: N}

PUT  /api/carrito/update/{product_id}/
     ├─ Body: {"cantidad": 3}
     └─ Response: {ok: true, mensaje: "...", cantidad_total: N}

DELETE /api/carrito/remove/{product_id}/
     └─ Response: {ok: true, mensaje: "..."}
```

---

## 🧪 Comandos de Prueba (Terminal)

### 1. Verificar Backend
```bash
# Checar si Django responde
curl -i http://0.0.0.0:8000/api/productos/
# Debe retornar 200 OK + JSON
```

### 2. Productos Disponibles
```bash
# Ver todos los productos
curl http://0.0.0.0:8000/api/productos/ | jq '.'

# Ver producto específico
curl http://0.0.0.0:8000/api/productos/1/ | jq '.'

# Buscar por nombre
curl "http://0.0.0.0:8000/api/productos/?q=Camiseta" | jq '.'

# Filtrar por categoría (Ropa = 2)
curl "http://0.0.0.0:8000/api/productos/?categoria=2" | jq '.'
```

### 3. Categorías
```bash
# Listar todas
curl http://0.0.0.0:8000/api/categorias/ | jq '.'

# Productos de una categoría
curl http://0.0.0.0:8000/api/categorias/2/productos/ | jq '.'
```

### 4. Carrito - Listar (sin requerimientos especiales)
```bash
# Ver carrito actual
curl http://0.0.0.0:8000/api/carrito/
# Respuesta: {"items": [], "total": "0.00"}
```

### 5. Carrito - Agregar Producto
```bash
# Agregar 1 unidad del producto 1
curl -X POST http://0.0.0.0:8000/api/carrito/add/ \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "cantidad": 1}'

# Respuesta: {"ok": true, "mensaje": "Camiseta Kawaii agregado al carrito", ...}

# Intentar agregar más del disponible (stock = 30)
curl -X POST http://0.0.0.0:8000/api/carrito/add/ \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "cantidad": 50}'

# Respuesta: {"error": "Stock insuficiente. Disponible: 30"}
```

### 6. Carrito - Actualizar Cantidad
```bash
# Cambiar cantidad a 5
curl -X PUT http://0.0.0.0:8000/api/carrito/update/1/ \
  -H "Content-Type: application/json" \
  -d '{"cantidad": 5}'

# Respuesta: {"ok": true, "mensaje": "Cantidad actualizada a 5", ...}

# Cambiar a 0 (elimina automáticamente)
curl -X PUT http://0.0.0.0:8000/api/carrito/update/1/ \
  -H "Content-Type: application/json" \
  -d '{"cantidad": 0}'

# Respuesta: {"ok": true, "mensaje": "Producto eliminado del carrito"}
```

### 7. Carrito - Eliminar Producto
```bash
# Eliminar producto 1
curl -X DELETE http://0.0.0.0:8000/api/carrito/remove/1/

# Respuesta: {"ok": true, "mensaje": "Camiseta Kawaii eliminado del carrito"}

# Intentar eliminar que no existe
curl -X DELETE http://0.0.0.0:8000/api/carrito/remove/999/

# Respuesta: {"error": "Producto no en carrito"}
```

---

## 🚀 Comandos para Iniciar Servidores

### Backend Django
```bash
# Terminal 1
cd /home/bonifacio/Ecomerce/EcomerceDAE

# Activar entorno virtual (si existe)
source venv/bin/activate  # Linux/Mac
# o
venv\Scripts\activate     # Windows

# Iniciar servidor
python manage.py runserver 0.0.0.0:8000

# Alternativamente
python manage.py runserver 8000
```

### Frontend React
```bash
# Terminal 2
cd /home/bonifacio/Ecomerce/frontend

# Instalar dependencias (primera vez)
npm install

# Iniciar dev server
npm run dev

# Output esperado:
# ➜  Local:   http://localhost:5174/
# ➜  press h + enter to show help
```

### Cargar Datos de Prueba
```bash
# En el mismo directorio de manage.py
python manage.py loaddata tienda/fixtures/datos.json

# Verificar carga
python manage.py shell
>>> from tienda.models import Producto
>>> print(Producto.objects.count())  # Debe mostrar 3
>>> for p in Producto.objects.all():
...     print(f"{p.nombre}: ${p.precio}")
```

---

## 📋 Secuencia de Prueba Recomendada

### Test 1: Carrito Básico (2 min)
```bash
# Terminal 3 (pruebas)

# 1. Ver carrito vacío
curl http://0.0.0.0:8000/api/carrito/

# 2. Agregar producto 1
curl -X POST http://0.0.0.0:8000/api/carrito/add/ \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "cantidad": 2}'

# 3. Ver carrito con item
curl http://0.0.0.0:8000/api/carrito/

# 4. Actualizar cantidad a 3
curl -X PUT http://0.0.0.0:8000/api/carrito/update/1/ \
  -H "Content-Type: application/json" \
  -d '{"cantidad": 3}'

# 5. Eliminar
curl -X DELETE http://0.0.0.0:8000/api/carrito/remove/1/

# 6. Verificar vacío
curl http://0.0.0.0:8000/api/carrito/
```

### Test 2: Stock Validation (1 min)
```bash
# Agregar cantidad > stock
curl -X POST http://0.0.0.0:8000/api/carrito/add/ \
  -H "Content-Type: application/json" \
  -d '{"product_id": 1, "cantidad": 999}'

# Debe rechazar con error
```

### Test 3: Categorías (1 min)
```bash
# Ver categorías
curl http://0.0.0.0:8000/api/categorias/ | jq '.[] | {id, nombre}'

# Ver productos de categoría 2 (Ropa)
curl http://0.0.0.0:8000/api/categorias/2/productos/ | jq '.'
```

### Test 4: Frontend (Navegador) (3-5 min)
```
1. Abrir http://localhost:5174
2. Ver productos con imágenes
3. Click [Agregar] → Ver actualización instantánea
4. Ir a Carrito → Ver item
5. Click [+] → Incrementar
6. Pasar mouse sobre nombre → Ver prefetch en DevTools
7. Click Categorías → Seleccionar una
8. Ver prefetch al hover de categoría
9. Click [X] → Eliminar producto
```

---

## 🔍 DevTools Tips (Firefox/Chrome)

### Network Tab (Verificar Prefetch)
```
1. F12 → Network Tab
2. Ir a página Categorías
3. Pasar mouse sobre una categoría
4. Buscar: GET /api/categorias/{id}/productos/
5. Debe estar ANTES de hacer click
6. ✅ Prefetch está funcionando
```

### Console (Verificar Errores)
```
1. F12 → Console
2. Si hay errores en rojo, investigar
3. Buscar: "Error", "TypeError", "404"
4. Reporting a problemas específicos
```

### Storage Tab (Ver Sesión)
```
1. F12 → Application/Storage
2. Cookies → localhost
3. Ver: sessionid de Django
4. Confirma que carrito se mantiene
```

---

## 🐛 Problemas Comunes y Soluciones

### Puerto 8000 ya está en uso
```bash
# Encontrar proceso
lsof -i :8000

# Matar proceso
kill -9 <PID>

# o mejor aún
pkill -f "python manage.py"
```

### Puerto 5174 en uso
```bash
# Encontrar
lsof -i :5174

# Matar
pkill -f "npm run dev"
```

### CORS Error en Frontend
```
Error: Access to fetch at 'http://0.0.0.0:8000' from origin 'http://localhost:5174'

Solución:
- Verificar que vite.config.js tiene proxy configurado
- Proxy configurado para /api/ y /media/
- Reiniciar servidor npm (ctrl+c, npm run dev)
```

### Carrito vacío (sesión no persiste)
```bash
# Limpiar sesiones Django
python manage.py shell
>>> from django.contrib.sessions.models import Session
>>> Session.objects.all().delete()
>>> quit()

# Refresh navegador
```

### Imágenes no cargan
```
Error: 404 en imágenes

Solución:
- Verificar que imagen es URL absoluta (https://images.unsplash.com/...)
- Si es relativa (/media/...), verificar que MEDIA_URL está configurado
- Verificar que url estática es correcta en response JSON
```

---

## 📊 Respuestas Esperadas

### GET /api/carrito/ (Vacío)
```json
{
  "items": [],
  "total": "0.00",
  "cantidad_items": 0
}
```

### GET /api/carrito/ (Con items)
```json
{
  "items": [
    {
      "id": 1,
      "nombre": "Camiseta Kawaii",
      "precio": "25.00",
      "cantidad": 2,
      "subtotal": "50.00",
      "stock": 30,
      "imagen": "https://images.unsplash.com/..."
    }
  ],
  "total": "50.00",
  "cantidad_items": 1
}
```

### POST /api/carrito/add/ (Exitoso)
```json
{
  "ok": true,
  "mensaje": "Camiseta Kawaii agregado al carrito",
  "cantidad_total": 2
}
```

### POST /api/carrito/add/ (Stock insuficiente)
```json
{
  "error": "Stock insuficiente. Disponible: 30"
}
```

---

## 🎯 Matriz de Verificación Rápida

```
┌─────────────────────────────────┬─────────┐
│ Aspecto                         │ Status  │
├─────────────────────────────────┼─────────┤
│ Backend respondiendo            │ ✅      │
│ Frontend en puerto correcto     │ ✅      │
│ Productos con imágenes          │ ✅      │
│ Categorías cargando             │ ✅      │
│ Carrito agregando items         │ ✅      │
│ Actualizar cantidad             │ ✅      │
│ Eliminar productos              │ ✅      │
│ Total recalculado               │ ✅      │
│ Prefetch visible en Network     │ ✅      │
│ Stock validado                  │ ✅      │
│ Sesión persistida               │ ✅      │
│ Optimistic update               │ ✅      │
│ Rollback en error               │ ✅      │
│ Todos requisitos                │ ✅ 100% │
└─────────────────────────────────┴─────────┘
```

---

## 📞 Contacto / Soporte

- **Código Backend**: `/home/bonifacio/Ecomerce/EcomerceDAE/tienda/views.py`
- **Código Frontend**: `/home/bonifacio/Ecomerce/frontend/src/`
- **Documentación**: Ver archivos `.md` en `/home/bonifacio/Ecomerce/`

---

*Referencia rápida - 24 de noviembre de 2025*
*Última actualización: v1.0 - Todos los endpoints operativos*
