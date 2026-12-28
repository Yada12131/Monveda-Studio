# Monveda Studio

Generador de flyers y piezas gráficas editables para **Monveda Repostería** (`@monveda.reposteria`), diseñado para optimizar la creación de contenido en redes sociales con exportación vectorial lista para **Adobe Illustrator (`.ai` / `.svg`)** y **PNG en alta resolución**.

## Características principales

- **Identidad de marca oficial:** utiliza exclusivamente la paleta de colores (`#C69FA5`, `#2E2B2C`, `#FAF7F6`, `#FFFFFF`) y las tipografías del logo de Monveda (**Playfair Display**, **Dancing Script** y **Montserrat**).
- **Logo vectorial integrado:** emblema de Monveda Repostería en SVG escalable sin pérdida de calidad.
- **Formatos para Instagram:**
  - Feed Vertical `4:5` (`1080×1350`)
  - Cuadrado `1:1` (`1080×1080`)
  - Story / Reel `9:16` (`1080×1920`)
- **3 Plantillas de diseño:**
  1. **Clásico Sticker:** título y precio con contorno blanco grueso para máxima legibilidad.
  2. **Tarjeta Editorial:** composición centrada con sello circular de precio.
  3. **Vitrina Arco:** marco en arco elegante para resaltar fotografías de postres.
- **Llamados a la acción con hipervínculo:** soporte para múltiples botones con enlaces (`WhatsApp`, `Instagram`, catálogo, etc.) y sección de notas/observaciones.
- **Persistencia en la nube (Turso):** guarda y reutiliza diseños completos, títulos principales y botones con enlace en tiempo real.
- **Exportación editable:** descarga en `.svg` organizado por capas (`Fondo`, `Foto_Producto`, `Textos`, `Logo_Monveda`, `Notas`) para abrir en Adobe Illustrator y guardar como `.ai`.

## Uso local

1. Clona el repositorio:
   ```bash
   git clone https://github.com/Yada12131/Monveda-Studio.git
   cd Monveda-Studio
   ```
2. Inicia un servidor local (por ejemplo con Python):
   ```bash
   python -m http.server 8080
   ```
3. Abre `http://localhost:8080` en tu navegador.
