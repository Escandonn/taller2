# 📌 Taller Flutter: Navegación, Widgets y Ciclo de Vida

## 📝 Contexto
Este proyecto simula una **app de logística para un startup**, en la que se gestionan productos, se muestran en una grilla, se navega a detalles con distintos métodos de enrutamiento (`go`, `push`, `replace`) y se abre un modal para mostrar mensajes emergentes.  
El objetivo es **comprender la navegación con go_router, el paso de parámetros, el ciclo de vida de un StatefulWidget y el uso de widgets intermedios**.

---

## 🎯 Objetivo General
Desarrollar una aplicación en **Flutter** que implemente:
1. Navegación con `go_router`.
2. Paso de parámetros entre pantallas.
3. Diferencias de comportamiento entre `go`, `push` y `replace`.
4. Uso de widgets intermedios (`GridView`, `TabBar`, `ExpansionTile`).
5. Evidencia del ciclo de vida de un `StatefulWidget`.

---

## ✅ Requisitos del ejercicio

1. **Navegación y paso de parámetros**
   - Implementar la navegación utilizando `go_router`.
   - Pasar al menos un parámetro desde una pantalla principal hacia una secundaria.
   - Mostrar el valor del parámetro en la pantalla de destino.
   - Demostrar la diferencia entre `go`, `push` y `replace`.

   ___Aquí va la imagen: diagrama de navegación (Home → Detail → Modal, con flechas indicando go/push/replace)___

2. **Implementación de widgets**
   - Incluir un `GridView` para mostrar una lista de elementos.
   - Usar un `TabBar` para manejar secciones dentro de una pantalla.
   - Incluir un tercer widget (en este caso, `ExpansionTile`).

   ___Aquí va la imagen: captura de pantalla de la pestaña "Grid" mostrando ítems___  
   ___Aquí va la imagen: captura de pantalla de la pestaña "Info" mostrando ExpansionTile y botones___

3. **Evidencia del ciclo de vida**
   - Registrar en consola con `print()` la ejecución de:
     - `initState()`
     - `didChangeDependencies()`
     - `build()`
     - `setState()`
     - `dispose()`

   ___Aquí va la imagen: salida de consola mostrando la ejecución de los métodos del ciclo de vida___

4. **Documentación**
   - Explicar la **arquitectura/navegación**: qué rutas existen y cómo se envían parámetros.
   - Explicar qué widgets se usaron y la razón de su elección.
   - Contextualizar con un **problema real** (gestión de productos en logística).

---

## 🏗️ Arquitectura de la navegación

- `/` → **HomePage**  
  - Pestaña 1: `GridView` con lista de ítems.  
  - Pestaña 2: `ExpansionTile` + botones de navegación (`go`, `push`, `replace`).  

- `/detail/:item` → **DetailPage**  
  - Recibe el parámetro `:item`.  
  - Muestra el valor y un contador que se incrementa con `setState`.  
  - Evidencia el ciclo de vida.  

- `/modal/:msg` → **ModalPage**  
  - Recibe un mensaje como parámetro.  
  - Muestra contenido en un contenedor tipo tarjeta.  

---

## 🧩 Widgets usados

- **GridView**: permite mostrar elementos de manera organizada en una cuadrícula (caso real: lista de productos).  
- **TabBar + TabBarView**: organiza la pantalla en secciones, mejorando la usabilidad.  
- **ExpansionTile**: usado como tercer widget, muestra información expandible (caso real: documentación de funciones de navegación).  

---

## 🔄 Ciclo de vida del StatefulWidget

1. **initState()**  
   - Se ejecuta al crear el widget. Ideal para inicializar datos.  
2. **didChangeDependencies()**  
   - Se ejecuta después de `initState` y cuando cambian dependencias.  
3. **build()**  
   - Se ejecuta cada vez que la UI necesita redibujarse.  
4. **setState()**  
   - Método usado para notificar que el estado cambió y redibujar la UI.  
5. **dispose()**  
   - Se ejecuta cuando el widget se destruye. Ideal para liberar recursos.  

___Aquí va la imagen: flujo cronológico de métodos (initState → didChangeDependencies → build → setState → build → dispose)___





## 📂 Estructura del proyecto

```
lib/
│── main.dart
│── pages/
│   │── home_page.dart
│   │── detail_page.dart
│   │── modal_page.dart
```

---

## ✅ Conclusión

Este ejercicio permite comprender:

* Cómo estructurar la navegación en Flutter con `go_router`.
* Cómo se pasan parámetros entre pantallas.
* Cómo se comportan `go`, `push` y `replace`.
* Cómo funcionan widgets intermedios (GridView, TabBar, ExpansionTile).
* Cómo evidenciar y entender el ciclo de vida de un StatefulWidget.

```


