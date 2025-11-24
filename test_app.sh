#!/bin/bash

echo "🔍 Testing Ecommerce Application..."
echo ""

echo "1. Testing Django Backend..."
django_status=$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1:8000/api/productos/)
if [ "$django_status" = "200" ]; then
    echo "   ✅ Django API: Running on http://127.0.0.1:8000"
else
    echo "   ❌ Django API: Not responding (HTTP $django_status)"
fi

echo ""
echo "2. Testing React Frontend..."
vite_status=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:5174/)
if [ "$vite_status" = "200" ]; then
    echo "   ✅ React Vite: Running on http://localhost:5174"
else
    echo "   ❌ React Vite: Not responding (HTTP $vite_status)"
fi

echo ""
echo "3. Testing API Endpoints..."

# Test products
prod_count=$(curl -s http://127.0.0.1:8000/api/productos/ 2>/dev/null | python3 -c "import json, sys; print(len(json.load(sys.stdin)))" 2>/dev/null || echo "0")
echo "   📦 Products: $prod_count products loaded"

# Test categories
cat_count=$(curl -s http://127.0.0.1:8000/api/categorias/ 2>/dev/null | python3 -c "import json, sys; print(len(json.load(sys.stdin)))" 2>/dev/null || echo "0")
echo "   📂 Categories: $cat_count categories loaded"

# Test cart
cart_status=$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1:8000/api/carrito/)
echo "   🛒 Cart API: HTTP $cart_status"

echo ""
echo "✨ Application Ready!"
echo ""
echo "Frontend: http://localhost:5174"
echo "Backend: http://127.0.0.1:8000"
echo "Admin: http://127.0.0.1:8000/admin"
