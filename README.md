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
- **24 Diseños / Plantillas boutique personalizables:**
  - Incluye estilos *Clásico Sticker*, *Tarjeta Editorial*, *Vitrina Arco*, *Polaroid Boutique*, *Menú / Sabores*, *Promo Explosiva* y 18 variaciones diferenciadas con marcos circulares, arcos invertidos, cápsulas, cintas diagonales, banners superiores, etiquetas colgantes, sellos estrella y tarjetas oscuras de lujo.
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

### Sincronización automática y logs en tiempo real
```bash
git pull origin main
```
O usa los scripts incluidos en Windows:
- **`actualizar-monveda.bat`** — Inicia sincronización automática continua cada 30 segundos (`-Watch`) mostrando los logs en tiempo real en consola y escribiendo en `sync.log`.
- **`ver-logs.bat`** — Abre una ventana dedicada de seguimiento en vivo (`tail -f`) sobre `sync.log`.
- **Visor integrado en la app:** Al correr localmente (`http://127.0.0.1:8080`), el panel **Logs en tiempo real** al final de la barra lateral transmite `sync.log` automáticamente cada 2 segundos junto con los eventos de la aplicación.

---

## Estructura del proyecto

- `index.html` — Aplicación completa (interfaz, motor de 24 plantillas SVG, exportador PNG/SVG, visor de logs en tiempo real y cliente HTTP de Turso).
- `logo-monveda.jpg` — Logo oficial de Monveda Repostería.
- `sync-monveda.ps1` / `actualizar-monveda.bat` / `ver-logs.bat` — Sincronización automática en tiempo real y visor live de `sync.log`.
- `README.md` — Documentación del proyecto.
