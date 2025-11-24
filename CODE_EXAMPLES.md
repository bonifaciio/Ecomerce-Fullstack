# 💻 EJEMPLOS DE CÓDIGO - React Query v5 + Optimistic Updates

## 1. HOOK: useAddToCarrito (Optimistic Update Completo)

```javascript
// src/hooks/useQueries.js

export function useAddToCarrito() {
  const queryClient = useQueryClient()
  
  return useMutation({
    // [1] Función que se ejecuta en servidor
    mutationFn: async ({ product_id, cantidad = 1 }) => {
      const resp = await fetch('/api/carrito/add/', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ product_id, cantidad })
      })
      if (!resp.ok) {
        const error = await resp.json()
        throw new Error(error.error || 'Error al agregar al carrito')
      }
      return resp.json()
    },

    // [2] Antes de enviar al servidor (Optimistic Update)
    onMutate: async ({ product_id, cantidad }) => {
      // Cancelar queries en vuelo
      await queryClient.cancelQueries({ queryKey: ['carrito'] })
      
      // Guardar datos anteriores (para rollback)
      const previousCarrito = queryClient.getQueryData(['carrito'])
      
      // ⚡ ACTUALIZAR UI INMEDIATAMENTE
      if (previousCarrito) {
        queryClient.setQueryData(['carrito'], (old) => ({
          ...old,
          items: [
            ...old.items.filter(item => item.id !== product_id),
            { ...old.items.find(item => item.id === product_id), cantidad }
          ].filter(Boolean),
          cantidad_items: (old.cantidad_items || 0) + 1
        }))
      }
      
      return { previousCarrito }
    },

    // [3] Si hay error en servidor (Rollback)
    onError: (err, variables, context) => {
      if (context?.previousCarrito) {
        queryClient.setQueryData(['carrito'], context.previousCarrito)
      }
    },

    // [4] Después de éxito en servidor (Resincronizar)
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['carrito'] })
    }
  })
}
```

---

## 2. USO: Agregar al Carrito en ProductCard

```javascript
// src/components/ProductCard.jsx

export default function ProductCard({ product, onAdd }) {
  const { prefetchProductDetail } = usePrefetch()
  const navigate = useNavigate()

  const handleMouseEnterCard = (e) => {
    // ⚡ Prefetch del detalle
    prefetchProductDetail(product.id)
    
    // Animación
    e.currentTarget.style.boxShadow = '0 10px 25px rgba(102, 126, 234, 0.2)'
  }

  return (
    <div
      className="product-card"
      onMouseEnter={handleMouseEnterCard}
      onMouseLeave={(e) => {
        e.currentTarget.style.boxShadow = '0 2px 8px rgba(0,0,0,0.1)'
      }}
    >
      {/* Imagen del producto */}
      <img
        src={product.imagen}
        className="product-image"
        onClick={() => navigate(`/producto/${product.id}`)}
      />
      
      {/* Badge con stock */}
      <div className="product-badge">⭐ {product.stock || 0}</div>
      
      {/* Información */}
      <div className="product-info">
        <h4 className="product-title">{product.nombre}</h4>
        <p className="product-description">{product.descripcion}</p>
        
        <div className="product-footer">
          <span className="product-price">
            ${parseFloat(product.precio).toFixed(2)}
          </span>
          
          {/* Botón de agregar */}
          <button
            className="btn-add"
            onClick={() => onAdd && onAdd(product)}
          >
            + Agregar
          </button>
        </div>
      </div>
    </div>
  )
}
```

---

## 3. USO: Home agregando al carrito

```javascript
// src/pages/Home.jsx

export default function Home() {
  const [searchParams, setSearchParams] = useSearchParams()
  const { data: categorias = [] } = useCategorias()
  const [categoria, setCategoria] = useState('todas')
  const [q, setQ] = useState('')
  const [showMessage, setShowMessage] = useState(false)
  const [messageText, setMessageText] = useState('')
  const navigate = useNavigate()
  const addMutation = useAddToCarrito()

  // Escuchar evento de "Agregar al carrito" desde ProductCard
  useEffect(() => {
    function handleAddCart(event) {
      const product = event.detail
      
      // ✨ AGREGAR AL CARRITO CON OPTIMISTIC UPDATE
      addMutation.mutate(
        { product_id: product.id, cantidad: 1 },
        {
          onSuccess: () => {
            // Mostrar mensaje de éxito
            setMessageText(`${product.nombre} agregado al carrito`)
            setShowMessage(true)
            
            // Redirigir a carrito después de 1.2s
            setTimeout(() => {
              setShowMessage(false)
              navigate('/carrito')
            }, 1200)
          },
          onError: (err) => {
            // Mostrar error
            alert(`Error: ${err.message}`)
          }
        }
      )
    }
    
    window.addEventListener('addToCart', handleAddCart)
    return () => window.removeEventListener('addToCart', handleAddCart)
  }, [addMutation, navigate])

  return (
    <div>
      {/* Hero Section */}
      <div className="hero">
        <h1>✨¡Nueva Colección Kawaii!✨</h1>
        <p>Descubre los outfits más lindos inspirados en la cultura otaku</p>
      </div>

      {/* Mensaje de éxito */}
      {showMessage && (
        <div className="alert-success">
          ✓ {messageText}
        </div>
      )}

      {/* Búsqueda y filtros */}
      <form onSubmit={(e) => e.preventDefault()}>
        <input
          type="text"
          placeholder="Buscar productos..."
          value={q}
          onChange={(e) => setQ(e.target.value)}
        />
        <select
          value={categoria}
          onChange={(e) => setCategoria(e.target.value)}
        >
          <option value="todas">Todas las categorías</option>
          {categorias.map(c => (
            <option key={c.id} value={c.id}>{c.nombre}</option>
          ))}
        </select>
        <button type="submit">🔍 Buscar</button>
      </form>

      {/* Grid de productos */}
      <ProductList q={q} categoria={categoria} />
    </div>
  )
}
```

---

## 4. COMPONENT: Cart con Optimistic Updates

```javascript
// src/components/Cart.jsx

export default function Cart({ items = [] }) {
  const updateMutation = useUpdateCarritoItem()
  const removeMutation = useRemoveFromCarrito()
  const [errors, setErrors] = useState({})

  // Calcular total
  const total = items.reduce(
    (s, it) => s + (parseFloat(it.precio || 0) * (it.cantidad || 1)),
    0
  )

  // Actualizar cantidad con optimistic update
  const handleUpdateQuantity = async (itemId, newQuantity) => {
    try {
      setErrors(prev => ({ ...prev, [itemId]: null }))
      
      if (newQuantity > 0) {
        // ⚡ OPTIMISTIC UPDATE
        await updateMutation.mutateAsync({
          product_id: itemId,
          cantidad: newQuantity
        })
      } else {
        // Si cantidad = 0, eliminar
        await removeMutation.mutateAsync(itemId)
      }
    } catch (err) {
      // ❌ Mostrar error (UI ya se revirtió automáticamente)
      setErrors(prev => ({ ...prev, [itemId]: err.message }))
    }
  }

  // Eliminar item con optimistic update
  const handleRemove = async (itemId) => {
    try {
      setErrors(prev => ({ ...prev, [itemId]: null }))
      await removeMutation.mutateAsync(itemId)
    } catch (err) {
      setErrors(prev => ({ ...prev, [itemId]: err.message }))
    }
  }

  if (!items || items.length === 0) {
    return (
      <div style={{ padding: '16px' }}>
        <h3>Carrito</h3>
        <p style={{ color: '#999' }}>El carrito está vacío.</p>
      </div>
    )
  }

  return (
    <div style={{ padding: '16px' }}>
      <h3>Carrito ({items.length} artículos)</h3>
      
      <ul style={{ listStyle: 'none', padding: 0 }}>
        {items.map((it) => (
          <li
            key={it.id}
            style={{
              marginBottom: 12,
              opacity: updateMutation.isPending ? 0.6 : 1,
              transition: 'opacity 0.2s ease'
            }}
          >
            <div style={{ display: 'flex', justifyContent: 'space-between' }}>
              <strong>{it.nombre}</strong>
              <span>${(parseFloat(it.precio) || 0).toFixed(2)}</span>
            </div>

            {/* Cantidad con input */}
            <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
              <label>Cantidad:</label>
              <input
                type="number"
                min="0"
                max={it.stock || 10}
                value={it.cantidad || 1}
                // ⚡ OPTIMISTIC UPDATE al cambiar
                onChange={(e) => handleUpdateQuantity(it.id, parseInt(e.target.value) || 0)}
                disabled={updateMutation.isPending}
                style={{ width: 60 }}
              />
              <span>
                Subtotal: ${((parseFloat(it.precio) || 0) * (it.cantidad || 1)).toFixed(2)}
              </span>
            </div>

            {/* Error message */}
            {errors[it.id] && (
              <div style={{ color: '#dc3545', fontSize: '0.85em' }}>
                ⚠️ {errors[it.id]}
              </div>
            )}

            {/* Botón eliminar */}
            <button
              onClick={() => handleRemove(it.id)}
              disabled={removeMutation.isPending}
            >
              {removeMutation.isPending ? 'Eliminando...' : 'Eliminar'}
            </button>
          </li>
        ))}
      </ul>

      {/* Total */}
      <div style={{ marginTop: 16, borderTop: '2px solid #007bff', paddingTop: 12 }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: '1.1em' }}>
          <strong>Total:</strong>
          <strong style={{ color: '#007bff' }}>
            ${total.toFixed(2)}
          </strong>
        </div>
      </div>
    </div>
  )
}
```

---

## 5. HOOK: usePrefetch para Precarga

```javascript
// src/hooks/useQueries.js

export function usePrefetch() {
  const queryClient = useQueryClient()
  
  return {
    // Prefetch del detalle de producto
    prefetchProductDetail: (id) => {
      queryClient.prefetchQuery({
        queryKey: ['product', id],
        queryFn: async () => {
          const resp = await fetch(`/api/productos/${id}/`)
          if (!resp.ok) throw new Error(`HTTP ${resp.status}`)
          return resp.json()
        }
      })
    },

    // Prefetch de productos por categoría
    prefetchProductosPorCategoria: (categoriaId) => {
      queryClient.prefetchQuery({
        queryKey: ['productosPorCategoria', categoriaId],
        queryFn: async () => {
          const resp = await fetch(
            `/api/categorias/${categoriaId}/productos/`
          )
          if (!resp.ok) throw new Error(`HTTP ${resp.status}`)
          return resp.json()
        }
      })
    }
  }
}
```

---

## 6. SETUP: QueryClientProvider en main.jsx

```javascript
// src/main.jsx

import { QueryClient, QueryClientProvider } from '@tanstack/react-query'

// Configurar React Query
const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 1000 * 60 * 5,      // 5 minutos
      gcTime: 1000 * 60 * 30,         // 30 minutos (antigua: cacheTime)
      retry: 1,                        // Reintentar 1 vez en error
      refetchOnWindowFocus: false      // No refetch al volver a tab
    }
  }
})

// Envolver app con QueryClientProvider
const root = createRoot(document.getElementById('root'))
root.render(
  <React.StrictMode>
    <QueryClientProvider client={queryClient}>
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<App />}>
            <Route index element={<Home />} />
            <Route path="producto/:id" element={<ProductPage />} />
            <Route path="carrito" element={<CartPage />} />
            <Route path="categorias" element={<Categorias />} />
            <Route path="categoria/:categoriaId" element={<ProductsByCategory />} />
          </Route>
        </Routes>
      </BrowserRouter>
    </QueryClientProvider>
  </React.StrictMode>
)
```

---

## 7. BACKEND: Endpoint con Validación

```python
# tienda/views.py

from django.http import JsonResponse
from django.views.decorators.http import require_http_methods
import json

@require_http_methods(["POST"])
def api_carrito_add(request):
    """POST /api/carrito/add/ - Agregar producto al carrito"""
    try:
        # Parse JSON
        data = json.loads(request.body)
        product_id = data.get('product_id')
        cantidad = data.get('cantidad', 1)
        
        # Validar producto existe
        producto = Producto.objects.get(id=product_id)
        
        # ✅ VALIDAR STOCK
        if cantidad > producto.stock:
            return JsonResponse({
                'error': f'Stock insuficiente. Disponible: {producto.stock}'
            }, status=400)
        
        # Obtener o crear carrito en sesión
        if 'carrito_items' not in request.session:
            request.session['carrito_items'] = {}
        
        carrito = request.session['carrito_items']
        product_id_str = str(product_id)
        
        # Agregar o actualizar cantidad
        if product_id_str in carrito:
            carrito[product_id_str] += cantidad
        else:
            carrito[product_id_str] = cantidad
        
        # Guardar sesión
        request.session.modified = True
        
        return JsonResponse({
            'success': True,
            'message': f'Agregado al carrito',
            'carrito_items': carrito
        })
    
    except json.JSONDecodeError:
        return JsonResponse({'error': 'JSON inválido'}, status=400)
    except Producto.DoesNotExist:
        return JsonResponse({'error': 'Producto no encontrado'}, status=404)
    except Exception as e:
        return JsonResponse({'error': str(e)}, status=500)
```

---

## 8. FLUJO COMPLETO: Desde UI hasta DB

```
┌─────────────────────────────────────────────────────────┐
│ USER: Click "Agregar al carrito"                        │
└────────────────────────┬────────────────────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │ ProductCard.onAdd(product)        │
        │ Emite evento 'addToCart'          │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │ Home.window.addEventListener()    │
        │ addMutation.mutate({...})         │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │ [1] onMutate (Optimistic)         │
        │ - Cancelar queries                │
        │ - Guardar estado anterior         │
        │ - ⚡ Actualizar UI               │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │ [2] POST /api/carrito/add/        │
        │ body: {product_id, cantidad}      │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │ Django Backend                    │
        │ - Parse JSON                      │
        │ - ✅ Validar stock                │
        │ - Guardar en session              │
        │ - Retornar {success: true}        │
        └────────────────┬──────────────────┘
                         │
                ┌────────┴──────────┐
                │                   │
        ┌───────▼────────┐   ┌──────▼────────┐
        │ onSuccess ✓    │   │ onError ❌    │
        │ Invalidar      │   │ Rollback UI   │
        │ cache carrito  │   │ Restaurar     │
        │ Resincronizar  │   │ Mostrar error │
        └────────────────┘   └───────────────┘
```

---

Este es el poder de **React Query v5 + Optimistic Updates** 🚀

¡Implementación profesional lista para producción!
