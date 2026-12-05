# Sistema GameZone - Actividad Semana 9 (Estilos Arquitectónicos)

Sistema web de catálogo y gestión de ventas de videojuegos desarrollado en **Python (Flask)** aplicando el estilo arquitectónico **Cliente-Servidor** y el patrón **Modelo-Vista-Controlador (MVC)**.

## Estructura del Proyecto

```text
gamezone/
├── app.py                     # Servidor principal Flask y carga inicial de BD
├── models.py                  # Capa de Modelo (Entidad Videojuego + JuegoService)
├── controllers.py             # Capa de Controlador (API REST /api/juegos y /api/ventas)
├── requirements.txt           # Dependencias del proyecto
├── iniciar_gamezone.bat       # Lanzador rápido con doble clic para Windows
├── README.md                  # Documentación del proyecto
├── instance/
│   └── gamezone.db            # Base de datos SQLite precargada
├── templates/
│   └── index.html             # Capa de Vista (Catálogo, filtros, buscador y modal)
└── static/
    ├── css/
    │   └── fondo.css          # Estilos del fondo consola y modo adaptable
    └── img/
        └── portadas/          # Portadas locales de los videojuegos (.jpg)
```

## Cómo ejecutar la aplicación

### Opción rápida (Windows)
Haz doble clic en **`iniciar_gamezone.bat`**. El script instalará las dependencias si faltan, abrirá el navegador automáticamente y levantará el servidor local.

### Opción manual (Terminal / VS Code)
1. Abre una terminal dentro de la carpeta `gamezone`.
2. Instala las dependencias:
   ```bash
   pip install -r requirements.txt
   ```
3. Inicia el servidor:
   ```bash
   python app.py
   ```
4. Abre tu navegador en:
   ```text
   http://127.0.0.1:5000
   ```

## Endpoints de la API REST

| Método | Ruta | Descripción |
| :--- | :--- | :--- |
| `GET` | `/` | Renderiza la interfaz web principal (`templates/index.html`). |
| `GET` | `/api/juegos` | Lista videojuegos en JSON. Soporta `?categoria=Accion`, `limit` y `offset`. |
| `POST` | `/api/ventas` | Registra una venta con control atómico de stock (`{"juego_id": 1, "cantidad": 1}`). |

## Nota sobre las portadas
La carpeta `static/img/portadas/` incluye 5 portadas locales listas para funcionar sin internet durante tu presentación. Si deseas usar las portadas oficiales, simplemente reemplaza los archivos `.jpg` conservando exactamente los mismos nombres:
- `elden-ring.jpg`
- `fc-25.jpg`
- `god-of-war.jpg`
- `gta-v.jpg`
- `pvz-gw2.jpg`
