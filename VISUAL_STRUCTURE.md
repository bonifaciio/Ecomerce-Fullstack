# 🎨 Estructura Visual de OtakuStyle

```
┌─────────────────────────────────────────────────────────────┐
│                     👘 OtakuStyle Navbar                     │
│  🛍️ Productos | 🏷️ Categorías | 🛒 Carrito                │
└─────────────────────────────────────────────────────────────┘

╔═════════════════════════════════════════════════════════════╗
║                       HOME PAGE (/)                         ║
╚═════════════════════════════════════════════════════════════╝

┌─────────────────────────────────────────────────────────────┐
│                     ✨HERO SECTION✨                         │
│          ¡Nueva Colección Kawaii!                           │
│  Descubre los outfits más lindos inspirados en...           │
│  [⭐ Ver Novedades]  [🔍 Más Variedades]                   │
└─────────────────────────────────────────────────────────────┘

┌────────────── BÚSQUEDA Y FILTROS ──────────────┐
│ [Buscar productos...] [Todas las categorías ▼] │
│ [🔍 Buscar]                                    │
└────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│              ✨ PRODUCTOS DESTACADOS ✨                      │
├────────────────┬────────────────┬────────────────────────────┤
│   PRODUCTO 1   │   PRODUCTO 2   │   PRODUCTO 3   │ ...      │
├────────────────┼────────────────┼────────────────┤
│ [IMG]          │ [IMG]          │ [IMG]          │          │
│ ⭐ Stock: 10   │ ⭐ Stock: 5    │ ⭐ Stock: 8    │          │
│ Top Crop       │ Abrigo         │ Falda          │          │
│ Pastel...      │ Plisada...     │ Ackoskada...   │          │
│ $33.00         │ $59.00         │ $79.90         │          │
│ [+ Agregar]    │ [+ Agregar]    │ [+ Agregar]    │          │
└────────────────┴────────────────┴────────────────┴──────────┘
```

---

## PÁGINA DE PRODUCTO

```
╔═════════════════════════════════════════════════════════════╗
║           PRODUCTO DETAIL PAGE (/producto/{id})             ║
╚═════════════════════════════════════════════════════════════╝

┌───────────────────────────────────────────────────────────┐
│                                                            │
│  ┌──────────────────┐     ┌──────────────────────────┐   │
│  │                  │     │ Top Crop Pastel Coreanο  │   │
│  │      [IMG]       │     │                          │   │
│  │    400x400       │     │ Top crop estilo coreano  │   │
│  │    muy linda     │     │ Perfecto para ...        │   │
│  │                  │     │                          │   │
│  │                  │     │ Disponibles en stock:    │   │
│  │                  │     │ 10 unidades              │   │
│  │                  │     │                          │   │
│  │                  │     │ $33.00                   │   │
│  │                  │     │                          │   │
│  │                  │     │ [Agregar al carrito]     │   │
│  │                  │     │ [Volver]                 │   │
│  │                  │     │                          │   │
│  └──────────────────┘     └──────────────────────────┘   │
│                                                            │
└───────────────────────────────────────────────────────────┘
```

---

## PÁGINA DE CATEGORÍAS

```
╔═════════════════════════════════════════════════════════════╗
║          CATEGORÍAS PAGE (/categorias)                      ║
╚═════════════════════════════════════════════════════════════╝

                    🏷️ Todas las Categorías

┌──────────────┬──────────────┬──────────────┬───────────┐
│    TOPS      │   FALDAS     │  ABRIGOS     │ ACCESORIOS│
├──────────────┼──────────────┼──────────────┼───────────┤
│              │              │              │           │
│   Ropa top   │  Faldas y    │  Abrigos de  │ Accesorios│
│ estilo otaku │  shorts      │ invierno     │  kawaii   │
│              │              │              │           │
│  [Ver → ]    │  [Ver → ]    │  [Ver → ]    │ [Ver → ] │
│              │              │              │           │
└──────────────┴──────────────┴──────────────┴───────────┘
                     (Al hover: prefetch)
```

---

## PÁGINA DE PRODUCTOS POR CATEGORÍA

```
╔═════════════════════════════════════════════════════════════╗
║    PRODUCTOS POR CATEGORÍA (/categoria/{id})               ║
╚═════════════════════════════════════════════════════════════╝

[← Volver a categorías]

                         🏷️ TOPS

Explora tops lindos inspirados en cultura otaku...

┌──────────────┬──────────────┬──────────────────────────┐
│   TOP 1      │   TOP 2      │   TOP 3        │ ...     │
├──────────────┼──────────────┼──────────────────────────┤
│ [IMG]        │ [IMG]        │ [IMG]          │         │
│ ⭐ Stock: 10 │ ⭐ Stock: 5  │ ⭐ Stock: 8    │         │
│ Top Crop...  │ Top Estilo.. │ Camiseta...    │         │
│ $33.00       │ $45.00       │ $38.90         │         │
│ Stock: 10    │ Stock: 5     │ Stock: 8       │         │
└──────────────┴──────────────┴──────────────────────────┘
```

---

## PÁGINA DE CARRITO

```
╔═════════════════════════════════════════════════════════════╗
║              CARRITO PAGE (/carrito)                        ║
╚═════════════════════════════════════════════════════════════╝

                      Mi Carrito

┌────────────────────────────┬──────────────────────────┐
│   ITEMS EN CARRITO         │  RESUMEN                 │
├────────────────────────────┼──────────────────────────┤
│                            │                          │
│ ┌──────────────────────┐   │  Total: $125.00          │
│ │ Top Crop Coreanο     │   │                          │
│ │ $33.00               │   │  [Proceder al pago]      │
│ │ Cantidad: [2] [↓↑]   │   │  [Seguir comprando]      │
│ │ Subtotal: $66.00     │   │                          │
│ │ [🗑️ Eliminar]        │   │                          │
│ │                      │   │                          │
│ ├──────────────────────┤   │                          │
│ │ Abrigo Plisada       │   │                          │
│ │ $59.00               │   │                          │
│ │ Cantidad: [1] [↓↑]   │   │                          │
│ │ Subtotal: $59.00     │   │                          │
│ │ [🗑️ Eliminar]        │   │                          │
│ │                      │   │                          │
│ └──────────────────────┘   │                          │
│                            │                          │
│ Total items: 2             │                          │
│ Subtotal: $125.00          │                          │
│                            │                          │
└────────────────────────────┴──────────────────────────┘
```

---

## FLUJO DE INTERACCIÓN CON OPTIMISTIC UPDATES

```
USUARIO ACCIÓN: Click "Agregar" en Home

                    ┌─────────────────────────┐
                    │  Usuario clicks Agregar │
                    └────────────┬────────────┘
                                 │
                    ┌────────────▼────────────┐
                    │ [INMEDIATO]             │
                    │ UI se actualiza:        │
                    │ - Carrito: +1 item      │
                    │ - Mostrar mensaje ✓     │
                    └────────────┬────────────┘
                                 │
                    ┌────────────▼────────────┐
                    │ [EN BACKGROUND]         │
                    │ POST /api/carrito/add/  │
                    └────────────┬────────────┘
                                 │
                ┌────────────────┴────────────────┐
                │                                 │
        ┌───────▼────────┐          ┌────────────▼────────┐
        │   ÉXITO (200)  │          │  ERROR (400/500)    │
        │                │          │                     │
        │ Cache se       │          │ UI revierte:        │
        │ resincroniza   │          │ - Carrito: -1 item  │
        │                │          │ - Mostrar error     │
        │ ✓ Guardado     │          │ - Mensaje de error  │
        └────────────────┘          └─────────────────────┘
```

---

## PREFETCH EN HOVER

```
USUARIO ACCIÓN: Mouse pasa sobre producto en Home

        ┌──────────────────────────┐
        │ Mouse entra a ProductCard │
        └────────────┬─────────────┘
                     │
        ┌────────────▼─────────────┐
        │ onMouseEnter trigger      │
        └────────────┬─────────────┘
                     │
        ┌────────────▼─────────────────────┐
        │ QueryClient.prefetchQuery()      │
        │ GET /api/productos/{id}/         │
        └────────────┬─────────────────────┘
                     │
        ┌────────────▼─────────────┐
        │ [EN BACKGROUND]          │
        │ Datos descargados        │
        │ Cacheados por 10 minutos │
        └────────────┬─────────────┘
                     │
        ┌────────────▼─────────────┐
        │ Usuario clicks en producto│
        └────────────┬─────────────┘
                     │
        ┌────────────▼─────────────┐
        │ ProductPage carga        │
        │ (datos YA EN CACHE)      │
        │ ⚡ INSTANTÁNEO            │
        └──────────────────────────┘
```

---

## REACT QUERY CACHE FLOW

```
┌─────────────────────────────────────────────────────────┐
│              REACT QUERY CACHE                          │
├─────────────────────────────────────────────────────────┤
│                                                         │
│ useProducts()                                           │
│ ├─ queryKey: ['products', q, categoria]               │
│ ├─ staleTime: 5 min                                    │
│ ├─ gcTime: 30 min                                      │
│ └─ Data cacheado por 5 min                             │
│                                                         │
│ useCarrito()                                            │
│ ├─ queryKey: ['carrito']                              │
│ ├─ staleTime: 1 min                                    │
│ ├─ gcTime: 30 min                                      │
│ └─ Se resincroniza frecuentemente                      │
│                                                         │
│ useCategorias()                                         │
│ ├─ queryKey: ['categorias']                            │
│ ├─ staleTime: 30 min                                   │
│ ├─ gcTime: 30 min                                      │
│ └─ Cacheado por mucho tiempo (cambia poco)            │
│                                                         │
│ MUTACIONES (con optimistic updates)                    │
│ ├─ useAddToCarrito()                                   │
│ │  ├─ onMutate → optimistic update                     │
│ │  ├─ onError → rollback                               │
│ │  └─ onSuccess → invalidate cache                     │
│ ├─ useUpdateCarritoItem()                              │
│ │  ├─ onMutate → update cantidad inmediato             │
│ │  ├─ onError → rollback a cantidad anterior           │
│ │  └─ onSuccess → resincronizar                        │
│ └─ useRemoveFromCarrito()                              │
│    ├─ onMutate → eliminar inmediato                    │
│    ├─ onError → restaurar item                         │
│    └─ onSuccess → resincronizar                        │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 🎨 PALETA DE COLORES

```
Gradiente Principal:
  #667eea (púrpura) → #764ba2 (púrpura oscuro)

Colores de Fondo:
  #f0e6ff - Lilas claro
  #e6f3ff - Azul claro
  #f0ffe6 - Verde claro

Textos:
  #333333 - Gris oscuro (títulos)
  #666666 - Gris medio (descripciones)
  #999999 - Gris claro (secundario)
  #FFFFFF - Blanco (en fondos oscuros)

Acciones:
  #667eea - Botones principales
  #84fab0 - Éxito
  #fa7e7e - Error
```

---

## 📊 ESTRUCTURA DE DATA (REACT QUERY)

```javascript
// Product
{
  id: 5,
  nombre: "Top Crop Pastel Coreanο",
  descripcion: "Top crop estilo coreano...",
  precio: "33.00",
  stock: 10,
  imagen: "https://..."
}

// Category
{
  id: 1,
  nombre: "Tops",
  descripcion: "Ropa top estilo otaku"
}

// Carrito
{
  items: [
    {
      id: 5,
      nombre: "Top Crop",
      precio: "33.00",
      cantidad: 2,
      stock: 10
    }
  ],
  total: 66.00,
  cantidad_items: 2
}
```

---

## 🔄 CICLO DE VIDA DE UNA COMPRA

```
1. HOME
   └─ Usuario ve productos
   └─ Hover → prefetch detalle
   └─ Click → va a ProductPage

2. PRODUCT DETAIL
   └─ Muestra info completa
   └─ Click "Agregar" → optimistic update
   └─ Toast: "✓ Agregado al carrito"
   └─ Redirect a /carrito (opcional)

3. CARRITO
   └─ Ve items agregados
   └─ Puede cambiar cantidades (con validation)
   └─ Puede eliminar items
   └─ Total se calcula automáticamente
   └─ Cada cambio: optimistic update + rollback si error

4. CHECKOUT (Futuro)
   └─ Proceder al pago
   └─ Completar pedido
```

¡Listo! Tu ecomerce está completamente implementado con React Query v5 y diseño Kawaii! 🎉👘✨
