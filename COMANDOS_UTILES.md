# 🔧 OtakuStyle - Comandos Útiles & Daily Developer Shortcuts

## 🚀 Comandos Más Usados

### Desarrollo Local
```bash
# Iniciar servidor de desarrollo (default: http://localhost:5173)
npm run dev

# Servir build de producción localmente (test antes de deploy)
npm run preview

# Ver en tiempo real con hot reload
npm run dev -- --open  # Abre automáticamente en navegador
```

### Build & Producción
```bash
# Build para producción
npm run build

# Build y ver análisis de tamaño
npm run build -- --analyze

# Ver tamaño de archivos generados
ls -lh dist/assets/
```

### Limpieza & Mantenimiento
```bash
# Limpiar node_modules (si hay conflictos)
rm -rf node_modules
npm install

# Limpiar cache de npm
npm cache clean --force

# Actualizar dependencias
npm update

# Checar que dependencias están outdated
npm outdated
```

---

## 📁 Navegación por Directorios

```bash
# Al directorio del proyecto
cd /home/bonifacio/Ecomerce

# Frontend específicamente
cd /home/bonifacio/Ecomerce/frontend

# Backend Django
cd /home/bonifacio/Ecomerce/EcomerceDAE

# Ver estructura
tree -L 2 frontend/
tree -L 2 EcomerceDAE/
```

---

## 💻 Setup Inicial (Primera Vez)

```bash
# 1. Navega al proyecto
cd /home/bonifacio/Ecomerce

# 2. Instala dependencias
npm install

# 3. Inicia desarrollo
npm run dev

# 4. En otra terminal, inicia Django backend
cd EcomerceDAE
python manage.py runserver

# 5. Abre navegador en http://localhost:5173
```

---

## 🎨 Editar Colores

### Cambiar Paleta Completa
```bash
# Archivo a editar
nano frontend/tailwind.config.js

# Sección importante:
# extend: {
#   colors: {
#     'sky-pastel': '#F0F7FF',
#     ...
#   }
# }

# Guarda: Ctrl+X, Y, Enter
# Vuelve a correr dev para ver cambios
```

### Agregar Un Nuevo Color
```javascript
// En tailwind.config.js
extend: {
  colors: {
    'nuevo-rosa': '#FFB6D9',
    'nuevo-verde': '#C8F7DC',
  }
}
```

Luego en componentes:
```jsx
className="bg-nuevo-rosa text-nuevo-verde"
```

---

## 🧩 Trabajar con Componentes

### Crear Nuevo Componente
```bash
# Crear archivo
touch frontend/src/components/MiComponente.jsx

# Estructura básica:
cat > frontend/src/components/MiComponente.jsx << 'EOF'
import React from 'react'

export default function MiComponente() {
  return (
    <div className="rounded-3xl bg-white/90 backdrop-blur-xl shadow-lg p-6">
      {/* Contenido aquí */}
    </div>
  )
}
EOF
```

### Ver Componentes Disponibles
```bash
ls -la frontend/src/components/
# Verás: Navbar, ProductCard, ProductList, etc.
```

### Editar Componente Existente
```bash
# Ejemplo: editar ProductCard
nano frontend/src/components/ProductCard.jsx

# O abrir en VS Code
code frontend/src/components/ProductCard.jsx
```

---

## 🎨 Trabajar con Estilos

### Editar CSS Global
```bash
nano frontend/src/styles.css

# Contiene:
# @tailwind base;
# @tailwind components;
# @tailwind utilities;
```

### Agregar Animación Personalizada
```javascript
// En tailwind.config.js
animation: {
  'float': 'float 3s ease-in-out infinite',
  'mi-anim': 'mi-anim 2s ease-in-out infinite'
}

// Luego en styles.css
@keyframes float {
  0%, 100% { transform: translateY(0px); }
  50% { transform: translateY(-20px); }
}

@keyframes mi-anim {
  0% { opacity: 0; }
  50% { opacity: 1; }
  100% { opacity: 0; }
}
```

Uso en componente:
```jsx
className="animate-float"
className="animate-mi-anim"
```

---

## 🖼️ Trabajar con Imágenes

### Optimizar Imágenes
```bash
# Ver imágenes actuales
ls -lh frontend/public/
ls -lh frontend/src/assets/

# Agregar imagen a public/
# (Automáticamente disponible como /nombre-archivo.ext)
```

### Lazy Load en Componentes
```jsx
<img 
  src={image}
  loading="lazy"  // ← Carga solo cuando es visible
  alt="descripción"
/>
```

---

## 📊 Monitorear Performance

### Tamaño de Build
```bash
npm run build

# Output importante:
# dist/index.html                0.40 kB │ gzip:  0.26 kB
# dist/assets/index.css         11.96 kB │ gzip:  2.91 kB
# dist/assets/index.js         237.21 kB │ gzip: 73.56 kB
```

### Tamaño de Archivos Individuales
```bash
# Ver componentes más pesados
cd frontend
find src -name "*.jsx" -exec wc -l {} + | sort -n
```

### Chrome DevTools
```
F12 → Network → reload
Mira:
- Tiempo de carga
- Tamaño de assets
- Waterfall de requests
```

---

## 🐛 Debugging & Troubleshooting

### Errores de Build
```bash
npm run build 2>&1 | tee build-errors.log

# Guarda errors en archivo para revisar después
# Si hay errores, busca "error" en el archivo:
grep -i error build-errors.log
```

### Errores en Desarrollo
```bash
# Terminal donde corre npm run dev
# Muestra errores en tiempo real
# Ctrl+Z para pause, Ctrl+C para quit
```

### Limpiar Cache
```bash
# Borrar .vite cache
rm -rf frontend/.vite

# Reiniciar dev
npm run dev
```

### Console Browser (F12)
```javascript
// En console, ver qué se carga
console.log(document.querySelectorAll('[class*="rounded"]'))

// Ver performance
performance.timing.loadEventEnd - performance.timing.navigationStart
```

---

## 📦 Gestión de Dependencias

### Ver Dependencias Instaladas
```bash
npm list

# O solo las principales:
npm list --depth=0
```

### Agregar Nueva Dependencia
```bash
# Instalar y guardar en package.json
npm install nombre-paquete

# Dev dependency
npm install -D nombre-paquete

# Versión específica
npm install nombre-paquete@1.2.3
```

### Actualizar Dependencia
```bash
# Tailwind a última versión
npm install -D tailwindcss@latest

# Lucide icons a última
npm install lucide-react@latest

# Todas las dependencias
npm update
```

---

## 🔄 Trabajar con Git

```bash
# Ver cambios
git status

# Agregar cambios
git add .

# Commit
git commit -m "Descripción del cambio"

# Ver historial
git log --oneline

# Crear rama
git checkout -b mi-rama

# Cambiar rama
git checkout main
```

---

## 🔍 Búsqueda y Reemplazo

### Buscar en archivos
```bash
# Buscar "ProductCard" en componentes
grep -r "ProductCard" frontend/src/

# Buscar líneas con "className=" en componentes
grep -n "className=" frontend/src/components/*.jsx | head -20

# Contar cuántos componentes hay
find frontend/src/components -name "*.jsx" | wc -l
```

### Reemplazar en archivos
```bash
# Reemplazar color en varios archivos
sed -i 's/bg-azure/bg-ocean-blue/g' frontend/src/components/*.jsx

# Solo mostrar cambios (sin aplicar)
sed 's/bg-azure/bg-ocean-blue/g' frontend/src/components/Navbar.jsx
```

---

## 🎯 Snippets Útiles

### Componente Base (Copy & Paste)
```jsx
import React from 'react'
import { ChevronRight } from 'lucide-react'  // Cambiar por ícono necesario

export default function MiComponente() {
  return (
    <div className="rounded-3xl bg-white/90 backdrop-blur-xl shadow-lg 
                    hover:shadow-2xl transition-all duration-500 p-6">
      {/* Contenido */}
    </div>
  )
}
```

### Card Responsiva
```jsx
<div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-8">
  {items.map((item) => (
    <div key={item.id} className="rounded-3xl bg-white/90 p-6">
      {/* Item content */}
    </div>
  ))}
</div>
```

### Botón Kawaii
```jsx
<button className="px-8 py-3 rounded-full bg-gradient-to-r 
                   from-ocean-blue to-turquesa-bright text-white
                   font-semibold hover:scale-105 active:scale-95
                   transition-transform duration-300 shadow-lg
                   hover:shadow-2xl">
  Acción
</button>
```

### Input con Focus Ring
```jsx
<input 
  type="text"
  placeholder="Búsqueda..."
  className="w-full px-4 py-2 rounded-full border-2 border-sky-blue-kawaii
             focus:border-azure-princess focus:outline-none
             bg-celeste-dream/50 backdrop-blur transition-all duration-300"
/>
```

---

## ⚡ Speed Hacks

### npm run dev Más Rápido
```bash
# Limpia cache antes de dev
rm -rf frontend/.vite frontend/dist
npm run dev

# O usa preview si solo necesitas ver el build
npm run preview
```

### Build Más Rápido
```bash
# Si solo necesitas los cambios recientes
git diff --name-only | xargs npm run build

# Pero normalmente:
npm run build --quiet  # Sin output extra
```

### Si npm install es lento
```bash
# Usar npm ci (ci = clean install)
npm ci  # Más rápido que npm install

# O con yarn
yarn install
```

---

## 📝 Logging Útil

### Ver Console en Real-Time
```bash
# En un componente
console.log('Componente renderizado', data)

# Abre F12 en navegador para ver
```

### Debug Mode
```jsx
// Al inicio de tu componente
if (import.meta.env.DEV) {
  console.log('DEV mode activado')
}

// En variable
const DEBUG = import.meta.env.DEV
```

### Logging en Build
```bash
npm run build -- --reporter=verbose

npm run build 2>&1 | tee build.log
# Luego revisar build.log
```

---

## 🔐 Variables de Entorno

### Crear .env.local
```bash
cat > frontend/.env.local << 'EOF'
VITE_API_URL=http://localhost:8000
VITE_APP_NAME=OtakuStyle
EOF
```

### Usar en Código
```javascript
const apiUrl = import.meta.env.VITE_API_URL
const appName = import.meta.env.VITE_APP_NAME
```

### Build con Env Específico
```bash
# Development
VITE_API_URL=http://localhost:8000 npm run dev

# Production
VITE_API_URL=https://api.midominio.com npm run build
```

---

## 🎯 Comandos por Escenario

### Escenario 1: Solo Revisar Visualmente
```bash
npm run dev
# Ctrl+C cuando termines
```

### Escenario 2: Hacer Cambios y Testear
```bash
# Terminal 1
npm run dev

# Terminal 2 (ver cambios mientras editas)
tail -f frontend/src/components/MiArchivo.jsx
```

### Escenario 3: Testear Build Final
```bash
npm run build
npm run preview
# Navega a http://localhost:4173
```

### Escenario 4: Preparar Deploy
```bash
# Limpia todo
rm -rf node_modules dist .vite
npm install

# Corre build
npm run build

# Verifica tamaños
ls -lh dist/assets/

# Copia dist/ a tu hosting
```

### Escenario 5: Solucionar Errores
```bash
# Clear cache
rm -rf .vite dist

# Fresh install
npm ci

# Run with verbose
npm run build -- --reporter=verbose

# Check console
npm run dev 2>&1
```

---

## 📊 Comandos Monitoreo

### Ver Procesos Node Corriendo
```bash
ps aux | grep node
# Muestra qué procesos están activos
```

### Matar proceso si se cuelga
```bash
# Si npm run dev se cuelga
kill -9 $(lsof -t -i:5173)  # Mata proceso en puerto 5173

# Luego:
npm run dev
```

### Monitorear Uso de Memoria
```bash
watch -n 1 'npm list | head -20'

# O simple:
npm list --depth=0
```

---

## 🎁 One-Liners Útiles

```bash
# Ver archivo sin abrir
cat frontend/package.json | grep version

# Contar líneas de código
find frontend/src -name "*.jsx" | xargs wc -l | tail -1

# Ver tamaño de carpeta
du -sh frontend/src

# Buscar TODO comments
grep -r "TODO\|FIXME" frontend/src/

# Último commit
git log --oneline -1

# Ver branch actual
git branch -v

# Sincronizar fork
git fetch upstream && git merge upstream/main
```

---

## 💡 Pro Tips

### Tip 1: Multi-Terminal Setup
```bash
# Terminal 1: npm run dev
# Terminal 2: python manage.py runserver (Django)
# Terminal 3: tail -f frontend/src/...

# 3 terminales = productividad máxima
```

### Tip 2: Bookmark en Browser
```
Ctrl+D en http://localhost:5173
Crea bookmark para acceso rápido
```

### Tip 3: Clear Browser Cache
```
F12 → Application → Clear site data
O: Ctrl+Shift+Delete
Útil si cambios no se ven
```

### Tip 4: VSCode Extensions
```
Instala:
- Tailwind CSS IntelliSense
- Lucide Icon
- Thunder Client (para probar API)
- GitLens (para git)
```

### Tip 5: Keyboard Shortcuts
```
VS Code:
Ctrl+P = Quick open file
Ctrl+F = Find in file
Ctrl+H = Find & replace
Ctrl+/ = Toggle comment
Ctrl+` = Toggle terminal
```

---

## 🚨 Emergencies

### El sitio no carga
```bash
# 1. Verifica que dev está corriendo
npm run dev

# 2. Verifica Django está corriendo
python manage.py runserver

# 3. Verifica puertos
lsof -i :5173
lsof -i :8000

# 4. Limpia cache
rm -rf .vite
npm run dev
```

### npm install falla
```bash
# 1. Limpia cache
npm cache clean --force

# 2. Borra node_modules
rm -rf node_modules

# 3. Reinstala
npm install

# 4. Si sigue fallando
npm ci  # Clean install
```

### Build no funciona
```bash
# 1. Chequea errores
npm run build 2>&1 | grep error

# 2. Limpia cache
rm -rf dist .vite

# 3. Reinstala deps
rm -rf node_modules
npm install

# 4. Build de nuevo
npm run build --verbose
```

---

## 📞 Recursos Rápidos

```
Tailwind Docs:
https://tailwindcss.com/docs

Lucide Icons:
https://lucide.dev

MDN (JavaScript):
https://developer.mozilla.org/es/

React:
https://react.dev

Vite:
https://vitejs.dev
```

---

## 🎯 Checklist Diario

```
Inicio de día:
☐ npm run dev en terminal 1
☐ python manage.py runserver en terminal 2
☐ Abre http://localhost:5173

Durante desarrollo:
☐ Haz cambios
☐ Mira cambios en tiempo real (hot reload)
☐ F12 si hay errores

Final de sesión:
☐ npm run build (validar producción)
☐ git status (ver cambios)
☐ git commit -m "..." (guardar cambios)
☐ Ctrl+C en terminales (cierra dev)
```

---

## 🌟 Resumen Rápido

| Necesito... | Comando |
|------------|---------|
| Iniciar dev | `npm run dev` |
| Ver cambios | Solo edita, auto hot-reload |
| Build final | `npm run build` |
| Ver build local | `npm run preview` |
| Nueva dependencia | `npm install nombre` |
| Limpiar cache | `rm -rf .vite dist` |
| Ver componentes | `ls src/components/` |
| Editar config | `nano tailwind.config.js` |
| Ver errores build | `npm run build 2>&1` |
| Agregar color | Edita `tailwind.config.js` |

---

**Documento:** Daily Commands & Shortcuts v1.0  
**Versión:** Production Ready  
**Última update:** 2024

¡Que sea productivo tu desarrollo! 🚀💙
