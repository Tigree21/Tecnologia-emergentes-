# ShopVerse — Full-Stack App con Supabase + Vercel

Proyecto académico que integra un backend en tiempo real con **Supabase (PaaS)**,
control de versiones con **Git/GitHub** y despliegue en **Vercel**.

## Arquitectura

```
index.html      → Landing page (estática)
shop.html       → Tienda pública con Realtime (CRUD: Read)
admin.html      → Panel admin con CRUD completo (Create, Read, Update, Delete)
supabase-config.js → Configuración del cliente Supabase
supabase-schema.sql → Esquema SQL (tabla, políticas RLS, Realtime)
vercel.json     → Configuración de despliegue Vercel
```

## Stack

| Capa        | Tecnología                          |
|-------------|-------------------------------------|
| Frontend    | HTML + CSS + JavaScript (vanilla)   |
| Backend     | Supabase (PostgreSQL + REST API)    |
| Realtime    | Supabase Realtime (WebSockets)      |
| Hosting     | Vercel (static + serverless)        |
| Versionado  | Git + GitHub                        |

## Setup paso a paso

### 1. Supabase — Crear proyecto

1. Ve a [supabase.com](https://supabase.com) → **New project**
2. Elige región y contraseña de base de datos
3. Una vez creado, ve a **SQL Editor** → pega el contenido de `supabase-schema.sql` → **Run**
4. Ve a **Database → Replication** → asegúrate de que la tabla `products` esté publicada con eventos INSERT/UPDATE/DELETE
5. Ve a **Authentication → Settings** → deshabilita "Confirm email" si quieres registro rápido (opcional)

### 2. Configurar credenciales

1. Ve a **Project Settings → API**
2. Copia **Project URL** y **anon public key**
3. Abre `supabase-config.js` y reemplaza los valores:

```js
const SUPABASE_URL = 'https://TU_PROYECTO.supabase.co'
const SUPABASE_ANON_KEY = 'tu-anon-key'
```

### 3. Git — Inicializar repositorio

```bash
git init
git add .
git commit -m "feat: ShopVerse app with Supabase CRUD + Realtime"
```

### 4. GitHub — Subir repositorio

```bash
# Crear repo en github.com (sin README, sin .gitignore)
git remote add origin https://github.com/TU_USUARIO/shopverse.git
git branch -M main
git push -u origin main
```

### 5. Vercel — Desplegar

1. Ve a [vercel.com](https://vercel.com) → **Add New → Project**
2. Importa el repositorio `shopverse`
3. Configuración: Framework = **Other**, Build = vacío, Output = vacío
4. **Deploy**
5. ¡Listo! La app estará en `https://shopverse.vercel.app`

## Funcionalidades

### CRUD Completo (`admin.html`)

| Operación | Endpoint              | Descripción                  |
|-----------|-----------------------|------------------------------|
| Create    | `supabase.insert()`   | Agrega nuevo producto        |
| Read      | `supabase.select()`   | Lista todos los productos    |
| Update    | `supabase.update()`   | Edita producto existente     |
| Delete    | `supabase.delete()`   | Elimina producto             |

### Realtime (`shop.html` + `admin.html`)

- Suscripción a cambios en la tabla `products`
- Cuando alguien crea/edita/elimina desde admin, la tienda se actualiza automáticamente
- Indicador visual de conexión Realtime (punto verde)

### Autenticación (opcional)

El esquema SQL usa RLS:
- **SELECT**: público (cualquiera puede ver productos)
- **INSERT/UPDATE/DELETE**: solo usuarios autenticados

Para probar el panel admin sin autenticación, puedes eliminar temporalmente las políticas RLS
desde **Supabase → Authentication → Policies**.

## Reflexión — Ventajas de PaaS

| Aspecto                | Modelo Tradicional                 | PaaS (Supabase)                    |
|------------------------|------------------------------------|-------------------------------------|
| Infraestructura        | Servidor propio, config manual     | Gestionado automáticamente         |
| Base de datos          | Instalar/configurar PostgreSQL     | Lista desde el inicio              |
| API REST               | Crear desde cero (Express/FastAPI) | Generada automáticamente           |
| Realtime               | Implementar WebSockets manual      | Activado con un clic + publicación |
| Autenticación          | Integrar librerías externas        | Built-in (email, OAuth, magic link)|
| Seguridad              | Configurar manual                  | RLS + políticas por fila           |
| Escalabilidad          | Requiere inversión anticipada      | Escala bajo demanda                |
| Mantenimiento          | Tú eres responsable                | Gestionado por el proveedor        |
