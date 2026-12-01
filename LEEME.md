# Girlie · Agenda de turnos (versión para hosting propio)

Archivos: `index.html`, `manifest.webmanifest`, 3 íconos y `setup.sql`.
Los menús de cada sitio cambian seguido, así que los nombres de abajo pueden variar un poco.

## 1. Crear la base de datos (Supabase, plan gratis)
1. Creá una cuenta en supabase.com y un proyecto nuevo.
2. Abrí **SQL Editor**, pegá el contenido de `setup.sql` y tocá **Run**.

## 2. Registro de usuarios
Cada persona que se cree una cuenta tiene su propia agenda: nadie ve los turnos de otro. Para crearla, se toca **Crear cuenta nueva** en la pantalla de entrada. Por defecto Supabase pide confirmar el email; podés dejarlo así (recomendado) en los ajustes de Authentication.

## 3. Pegar las claves en la agenda
1. En **Project Settings > API** copiá la **Project URL** y la clave pública (**anon** o **publishable**).
2. Abrí `index.html` con el Bloc de notas y buscá `PEGAR_URL_AQUI` y `PEGAR_CLAVE_AQUI`. Reemplazalos por esos dos valores, dejando las comillas.
3. Nunca uses la clave **service_role**. La pública puede verse en la página: lo que protege los datos es el login.

## 4. Subir la página
**GitHub Pages:** creá un repositorio, subí los archivos (sin la carpeta, solo su contenido), y en Settings > Pages elegí la rama main. Te da un enlace público.
**Cloudflare Pages:** creá un proyecto con subida directa y arrastrá los archivos.

## 5. Acceso directo en el iPhone
Abrí el enlace en Safari, tocá compartir (cuadrado con flecha) y **Agregar a pantalla de inicio**. Queda con el ícono 💖 y abre como app.

## Notas
- Si un proyecto gratis de Supabase pasa mucho tiempo sin uso, puede pausarse. Entrá de vez en cuando; si se pausa, se reactiva desde el panel.
- Los turnos que cargaste en la versión de Claude no se pasan solos: hay que volver a cargarlos.
- Las agendas son separadas: ella y vos no verían los turnos del otro, salvo que usen la misma cuenta.
