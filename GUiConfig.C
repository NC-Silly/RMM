#ifndef GUI_CONFIG_H
#define GUI_CONFIG_H

/* GuiHNDL@1.4 Configuration */

#define GUI_VERSION "1.4"
#define GUI_MAX_ELEMENTS 256
#define GUI_MAX_WINDOWS 32
#define GUI_BUFFER_SIZE 4096

/* Display Settings */
#define GUI_DEFAULT_WIDTH 800
#define GUI_DEFAULT_HEIGHT 600
#define GUI_ENABLE_VSYNC 1
#define GUI_FRAMERATE_CAP 60

/* Theme Configuration */
#define GUI_THEME_COLOR_PRIMARY 0xFF6B9BD1
#define GUI_THEME_COLOR_SECONDARY 0xFF2C3E50
#define GUI_THEME_COLOR_ACCENT 0xFFE74C3C
#define GUI_THEME_COLOR_TEXT 0xFFFFFFFF
#define GUI_THEME_FONT_SIZE 14              
/* Input Settings */
#define GUI_ENABLE_KEYBOARD 1
#define GUI_ENABLE_MOUSE 1
#define GUI_MOUSE_SENSITIVITY 1.0f

/* Performance */
#define GUI_ENABLE_CACHING 1
#define GUI_RENDER_TIMEOUT 1000

#endif /* GUI_CONFIG_H */