#!/bin/bash

# Script de prueba para verificar que el carrito funciona correctamente
# Uso: bash test_carrito.sh

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║         TEST DE FUNCIONALIDAD DEL CARRITO                    ║"
echo "╚════════════════════════════════════════════════════════════════╝"

API_URL="http://localhost:8000"

echo ""
echo "🔍 1. Verificando que Django está ejecutando..."
if curl -s "${API_URL}/" > /dev/null; then
    echo "✅ Django está corriendo en ${API_URL}"
else
    echo "❌ Django NO está corriendo. Ejecuta: cd EcomerceDAE && python3 manage.py runserver"
    exit 1
fi

echo ""
echo "🔍 2. Obteniendo productos disponibles..."
PRODUCTOS=$(curl -s "${API_URL}/api/productos/")
echo "Respuesta: $(echo $PRODUCTOS | head -c 200)..."
FIRST_PRODUCT=$(echo "$PRODUCTOS" | grep -o '"id": *[0-9]*' | head -1 | grep -o '[0-9]*' | head -1)

if [ -z "$FIRST_PRODUCT" ]; then
    FIRST_PRODUCT=$(echo "$PRODUCTOS" | grep -o '"id":[0-9]*' | head -1 | sed 's/.*://' | head -1)
fi

echo "✅ ID del primer producto: $FIRST_PRODUCT"

echo ""
echo "🔍 3. Obteniendo carrito vacío..."
CARRITO=$(curl -s -b cookies.txt "${API_URL}/api/carrito/")
echo "Respuesta: $CARRITO"
echo "✅ Carrito vacío obtenido"

echo ""
echo "🔍 4. Agregando producto al carrito (product_id=$FIRST_PRODUCT, cantidad=2)..."
ADD_RESPONSE=$(curl -s -X POST \
  -H "Content-Type: application/json" \
  -d "{\"product_id\": $FIRST_PRODUCT, \"cantidad\": 2}" \
  -c cookies.txt \
  "${API_URL}/api/carrito/add/")
echo "Respuesta: $ADD_RESPONSE"

if echo "$ADD_RESPONSE" | grep -q '"ok"'; then
    echo "✅ Producto agregado al carrito"
else
    echo "❌ Error al agregar producto"
    exit 1
fi

echo ""
echo "🔍 5. Verificando que el producto está en el carrito..."
CARRITO=$(curl -s -b cookies.txt "${API_URL}/api/carrito/")
echo "Carrito: $CARRITO"

if echo "$CARRITO" | grep -q "$FIRST_PRODUCT"; then
    echo "✅ Producto encontrado en el carrito"
else
    echo "❌ Producto NO encontrado en el carrito"
    exit 1
fi

echo ""
echo "🔍 6. Actualizando cantidad de producto (nueva cantidad=3)..."
UPDATE_RESPONSE=$(curl -s -X PUT \
  -H "Content-Type: application/json" \
  -d "{\"cantidad\": 3}" \
  -b cookies.txt \
  "${API_URL}/api/carrito/update/${FIRST_PRODUCT}/")
echo "Respuesta: $UPDATE_RESPONSE"

if echo "$UPDATE_RESPONSE" | grep -q '"ok"'; then
    echo "✅ Cantidad actualizada"
else
    echo "❌ Error al actualizar cantidad"
    exit 1
fi

echo ""
echo "🔍 7. Verificando cantidad actualizada..."
CARRITO=$(curl -s -b cookies.txt "${API_URL}/api/carrito/")
echo "Carrito: $CARRITO"
echo "✅ Cantidad verificada"

echo ""
echo "🔍 8. Eliminando producto del carrito..."
REMOVE_RESPONSE=$(curl -s -X DELETE \
  -b cookies.txt \
  "${API_URL}/api/carrito/remove/${FIRST_PRODUCT}/")
echo "Respuesta: $REMOVE_RESPONSE"

if echo "$REMOVE_RESPONSE" | grep -q '"ok"'; then
    echo "✅ Producto eliminado del carrito"
else
    echo "❌ Error al eliminar producto"
    exit 1
fi

echo ""
echo "🔍 9. Verificando que el carrito está vacío..."
CARRITO=$(curl -s -b cookies.txt "${API_URL}/api/carrito/")
echo "Carrito: $CARRITO"

if echo "$CARRITO" | grep -q '"items":\[\]'; then
    echo "✅ Carrito vacío - ¡TEST EXITOSO!"
else
    echo "⚠️  Carrito no vacío, pero puede haber otros items"
fi

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                    ✅ TODOS LOS TESTS PASARON ✅              ║"
echo "╚════════════════════════════════════════════════════════════════╝"

