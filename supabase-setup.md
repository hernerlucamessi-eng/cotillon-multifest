# Configurar el panel de Cotillón Multifest

El panel y la tienda ya están preparados para usar Supabase como base de datos y almacenamiento de fotos. Falta conectar un proyecto propio para que las publicaciones sean reales y estén sincronizadas para todos los visitantes.

## 1. Crear el proyecto
1. Entrá en https://supabase.com/ y creá una cuenta/proyecto.
2. Guardá la contraseña de base de datos en un lugar seguro; no la pongas en GitHub.
3. En el proyecto, abrí SQL Editor, pegá el contenido de `supabase-setup.sql` y ejecutalo.\n4. **Antes de publicar la tienda**, abrí `supabase-security-hardening.sql`, reemplazá `REEMPLAZAR_POR_UUID_ADMIN` por el UUID real del único usuario administrador (Authentication > Users) y ejecutalo en SQL Editor. No ejecutes el archivo dejando el texto de reemplazo.

## 2. Crear el acceso privado
1. En Authentication > Users, agregá el correo que va a administrar la tienda.
2. Definí una contraseña segura.
3. Desactivá el registro público de usuarios en Authentication > Sign In / Providers (Email), para que solo los usuarios que agregues puedan entrar.\n4. Copiá el UUID del usuario administrador para usarlo en `supabase-security-hardening.sql`.

## 3. Conectar las claves públicas
1. En Project Settings > API buscá Project URL y la clave anon/public (no la service_role).
2. Abrí `supabase-config.js` en este repositorio y reemplazá los dos textos de ejemplo.
3. Guardá los cambios.

## 4. Entrar al panel
Cuando GitHub Pages termine de actualizar:
- Tienda: https://hernerlucamessi-eng.github.io/cotillon-multifest/
- Panel: https://hernerlucamessi-eng.github.io/cotillon-multifest/admin.html

## Cómo se organiza el catálogo
Cada producto puede tener una o varias categorías (por ejemplo, Globos y decoración + Cotillón y cumpleaños). La sección Todo incluye automáticamente todos los productos publicados. El panel permite subir la foto, editar precio, descripción, activar/desactivar y destacar productos.

**Seguridad:** nunca compartas ni publiques la clave service_role. La clave anon/public está diseñada para usarse en el navegador junto con RLS. La política de escritura debe quedar limitada al UUID del administrador en `supabase-security-hardening.sql`; no dejes permisos genéricos para `authenticated`. El endurecimiento no se aplica automáticamente desde GitHub: requiere ejecutar ese SQL en tu proyecto Supabase.
