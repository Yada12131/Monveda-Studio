# Monveda Studio

Generador de flyers y piezas gráficas editables para **Monveda Repostería** (`@monveda.reposteria`), diseñado para optimizar la creación de contenido en redes sociales con exportación vectorial lista para **Adobe Illustrator (`.ai` / `.svg`)** y **PNG en alta resolución**.

- **Aplicación en línea (GitHub Pages):** https://yada12131.github.io/Monveda-Studio/

---

## Características principales

- **Identidad de marca oficial:**
  - Logo oficial integrado ([logo-monveda.jpg](logo-monveda.jpg)) con recorte circular limpio.
  - Paleta de colores extraída del logo: Rosa terracota (`#C97178`), Dorado cálido (`#C39C6B`), Café oscuro (`#2B1B1E`) y Marfil (`#FAF7F6`).
  - Tipografías oficiales: **Playfair Display**, **Dancing Script** y **Montserrat**.
- **Formatos para Instagram:**
  - Feed Vertical `4:5` (`1080×1350`)
  - Cuadrado `1:1` (`1080×1080`)
  - Story / Reel `9:16` (`1080×1920`)
- **25 Diseños / Plantillas boutique personalizables:**
  - Incluye la plantilla editorial **`25. ★ Alta Repostería (Marca de Agua)`** inspirada directamente en la identidad oficial **MonVeDa Repostería** (doble marco arquitectónico, paspartú de galería, medallón de precio doble aro, frase oficial y capa independiente de marca de agua `<g id="Marca_de_Agua">`).
  - **Marca de Agua MonVeDa** activable en cualquiera de las 25 plantillas en 3 estilos: *Sutil (Patrón Fondo)*, *Editorial Pro (Fondo + Foto)* y *Sello Logo (Fondo + Foto)*, guardada junto al diseño en Turso.
  - Incluye también *Clásico Sticker*, *Tarjeta Editorial*, *Vitrina Arco*, *Polaroid Boutique*, *Menú / Sabores*, *Promo Explosiva* y 18 variaciones diferenciadas con marcos circulares, arcos invertidos, cápsulas, cintas diagonales, banners superiores, etiquetas colgantes, sellos estrella y tarjetas oscuras de lujo.
  - **6 selectores de color en vivo** (título, descripción, precio, fondo de etiqueta, fondo de precio y líneas/marcos) con paleta automática al cambiar de plantilla y botón *Restablecer paleta*.
  - **7 estilos de fondo:** Alto Impacto (Rosa Terracota), Gourmet Oscuro, Dorado Luxe, Bicolor Diagonal, Rayas Candy Stripes, Marfil/Crema y Rosa Palo.
- **Llamados a la acción y Generador de Links WhatsApp:**
  - Soporte para hasta 3 botones con hipervínculo (`<a href="...">`) y sección de **Notas / Observaciones**.
  - **Generador de Link WhatsApp** integrado: escribe el número y el mensaje (con saltos de línea y emojis) para generar el enlace `https://wa.me/...` automáticamente.
  - Guarda tus links de WhatsApp con un **nombre corto** en Turso, reutilízalos como Botón 1/2/3 o elimínalos cuando ya no los necesites.
- **Base de datos en tiempo real (Turso / libSQL):**
  - Indicador visual de conexión en tiempo real en el encabezado.
  - Guarda y reutiliza diseños completos (`flyers`), títulos principales (`saved_titles`), etiquetas superiores (`saved_badges`), botones (`saved_ctas`) y links de WhatsApp (`saved_wa_links`).
- **Exportación editable para Adobe Illustrator y PNG fiel:**
  - Descarga en `.svg` autocontenido (con el logo oficial embebido en base64) organizado por capas (`Fondo`, `Decoracion_Boutique`, `Marco_Trasero`, `Foto_Producto`, `Textos`, `Notas`, `Logo_Monveda`) para abrir en **Adobe Illustrator** (`Archivo → Abrir`) y guardar como `.ai` con `Ctrl + S`.
  - Descarga directa en `.png` a resolución real con tipografías de Google Fonts y logo embebidos.

---

## Uso local y actualización con Git

### Clonar por primera vez en otro PC
```bash
git clone https://github.com/Yada12131/Monveda-Studio.git
cd Monveda-Studio
python -m http.server 8080
```
Luego abre `http://localhost:8080` en tu navegador.

### Sincronización automática y logs en tiempo real (CMD)
```bash
git pull origin main
```
O abre directamente en Windows (doble clic):
- **`actualizar-monveda.bat`** — Abre una ventana CMD de sincronización automática continua cada 30 segundos (`-Watch`), mostrando los logs en tiempo real en la consola y registrándolos en `sync.log`.
- **`ver-logs.bat`** — Abre una ventana CMD dedicada en modo seguimiento en vivo (`tail -f`) sobre `sync.log`.

---

## Estructura del proyecto

- `index.html` — Aplicación completa (interfaz, motor de 24 plantillas SVG, exportador PNG/SVG y cliente HTTP de Turso).
- `logo-monveda.jpg` — Logo oficial de Monveda Repostería.
- `sync-monveda.ps1` / `actualizar-monveda.bat` / `ver-logs.bat` — Sincronización automática en tiempo real y visor CMD en vivo de `sync.log`.
- `README.md` — Documentación del proyecto.
