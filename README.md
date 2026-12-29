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
- **24 Diseños / Plantillas boutique:**
  - Incluye estilos *Clásico Sticker*, *Tarjeta Editorial*, *Vitrina Arco*, *Polaroid Boutique*, *Menú / Sabores*, *Promo Explosiva* y 18 variaciones adicionales con marcos dorados, tarjetas oscuras de lujo, cintas diagonales y sellos de precio.
  - 4 estilos de fondo, incluyendo **Alto Impacto (Rosa Terracota Vibrante)** para detener el scroll en redes sociales.
- **Llamados a la acción y Generador de Links WhatsApp:**
  - Soporte para hasta 3 botones con hipervínculo (`<a href="...">`) y sección de **Notas / Observaciones**.
  - **Generador de Link WhatsApp** integrado: escribe el número y el mensaje (con saltos de línea y emojis) para generar el enlace `https://wa.me/...` automáticamente.
  - Guarda tus links de WhatsApp con un **nombre corto** en Turso, reutilízalos como Botón 1/2/3 o elimínalos cuando ya no los necesites.
- **Base de datos en tiempo real (Turso / libSQL):**
  - Indicador visual de conexión en tiempo real en el encabezado.
  - Guarda y reutiliza diseños completos (`flyers`), títulos principales (`saved_titles`), etiquetas superiores (`saved_badges`), botones (`saved_ctas`) y links de WhatsApp (`saved_wa_links`).
- **Exportación editable para Adobe Illustrator:**
  - Descarga en `.svg` organizado por capas (`Fondo`, `Foto_Producto`, `Textos`, `Notas`, `Logo_Monveda`) para abrir en **Adobe Illustrator** (`Archivo → Abrir`) y guardar como `.ai` con `Ctrl + S`.
  - Descarga directa en `.png` a resolución real.

---

## Uso local y actualización con Git

### Clonar por primera vez en otro PC
```bash
git clone https://github.com/Yada12131/Monveda-Studio.git
cd Monveda-Studio
python -m http.server 8080
```
Luego abre `http://localhost:8080` en tu navegador.

### Bajar cambios actualizados rápidamente
```bash
git pull origin main
```

---

## Estructura del proyecto

- `index.html` — Aplicación completa (interfaz, motor de 24 plantillas SVG, exportador PNG/SVG y cliente HTTP de Turso).
- `logo-monveda.jpg` — Logo oficial de Monveda Repostería.
- `README.md` — Documentación del proyecto.
