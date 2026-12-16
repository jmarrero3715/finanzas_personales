# Mis finanzas

## 1. Información del proyecto

- **Autor:** Jazelis Marrero Negrón
- **Curso:** COMP2850 – Mobile Computing
- **Sección:** 202710.67609
- **Proyecto:** Finanzas personales
- **Lenguaje de programación:** Dart
- **Framework:** Flutter
- **Base de datos local:** Hive

### Propósito

Mis finanzas es una aplicación móvil desarrollada para facilitar
la administración de las finanzas personales. Permite registrar
ingresos y gastos, consultar el balance mensual, establecer
presupuestos y visualizar reportes de gastos por categoría.

La aplicación busca ofrecer una herramienta sencilla, accesible
y organizada que permita al usuario tener un mejor control de
sus movimientos financieros sin necesidad de una conexión a
Internet, cuentas de usuario o servicios bancarios externos.

## 2. Funciones implementadas

- Registro de ingresos y gastos.
- Consulta del balance mensual.
- Edición de movimientos existentes.
- Eliminación de movimientos con confirmación.
- Historial de movimientos.
- Búsqueda por descripción o categoría.
- Filtros por tipo de movimiento y categoría.
- Selector de mes y año.
- Creación de categorías personalizadas.
- Establecimiento, modificación y eliminación de presupuestos.
- Aviso cuando se supera el presupuesto mensual.
- Reportes de gastos por categoría.
- Comparación de gastos con el mes anterior.
- Almacenamiento persistente mediante Hive.
- Funcionamiento sin conexión a Internet.

### Reglas de negocio

- La aplicación utiliza únicamente dólares estadounidenses (USD).
- No se realizan conversiones de moneda.
- Las cantidades deben ser positivas y tener un máximo de dos
  decimales.
- Se acepta el punto o la coma como separador decimal.
- No se aceptan separadores de miles.
- Las cantidades monetarias se almacenan como números enteros
  en centavos. Por ejemplo, $12.35 se almacena como 1235.
- Cada movimiento se clasifica como ingreso o gasto.
- El balance mensual se calcula restando los gastos de los
  ingresos del mes seleccionado.
- El balance no representa un saldo bancario acumulado.
- Los ingresos no consumen el presupuesto mensual.
- Superar el presupuesto genera una advertencia en la sección
  de Presupuesto, pero no impide registrar nuevos gastos.
- El selector de mes afecta las cuatro secciones principales.
- Los filtros de búsqueda, tipo y categoría afectan únicamente
  el historial.
- Las categorías pueden añadirse, pero no pueden renombrarse
  ni eliminarse.
- No se permiten categorías duplicadas ni el nombre reservado
  "Todas".
- Se requiere confirmación antes de eliminar un movimiento.
- La edición conserva el identificador original del movimiento.
- Los presupuestos se almacenan por año y mes.
- Cuando no existe un presupuesto, se muestra un mensaje y se
  evita realizar divisiones entre cero.
- La descripción es opcional y permite hasta 120 caracteres.
- La aplicación funciona sin Internet una vez instalada.

## 3. Entorno de desarrollo

| Herramienta | Versión o descripción |
|---|---|
| Flutter | 3.50.0 |
| Dart | 3.14.0 |
| DevTools | 2.61.0 |
| Hive | 2.2.3 |
| Hive Flutter | 1.1.0 |
| IDE | Android Studio |
| Sistema operativo | Windows 11 |
| Plataforma objetivo | Android |
| Emulador | sdk gphone64 x86 64 |
| Identificador | emulator-5554 |
| Arquitectura | android-x64 |
| Versión de Android | Android 17 |
| Nivel de API | 37 |

El dispositivo identificado para la ejecución de la aplicación
es un emulador de Android configurado mediante Android Studio.

## 4. Instalación y ejecución

### Requisitos previos

- Tener Flutter y Dart instalados.
- Tener Git instalado.
- Tener Android Studio instalado.
- Tener configurado el Android SDK.
- Contar con un emulador de Android o un dispositivo compatible.

### Clonar el repositorio

```bash
git clone https://github.com/jmarrero3715/finanzas_personales.git
```

### Acceder a la carpeta del proyecto

```bash
cd finanzas_personales
```

### Instalar las dependencias

```bash
flutter pub get
```

### Verificar los dispositivos disponibles

```bash
flutter devices
```

### Ejecutar la aplicación

```bash
flutter run
```

También se puede seleccionar directamente el emulador:

```bash
flutter run -d emulator-5554
```

Durante la preparación inicial se necesita conexión a Internet
para descargar las herramientas y dependencias. Una vez instalada,
la aplicación puede funcionar sin conexión, ya que todos los datos
se almacenan localmente mediante Hive.

## 5. Estructura del proyecto

```text
finanzas_personales/
├── android/
├── ios/
├── linux/
├── macos/
├── web/
├── windows/
├── lib/
│   ├── main.dart
│   ├── domain.dart
│   ├── store.dart
│   ├── home.dart
│   └── movement_form.dart
├── test/
│   ├── domain_test.dart
│   ├── store_test.dart
│   └── widget_test.dart
├── docs/
│   ├── entorno.md
│   ├── pruebas-manuales.md
│   └── capturas/
├── .gitignore
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

### Descripción de los archivos principales

| Archivo | Responsabilidad |
|---|---|
| main.dart | Inicializa Flutter, Hive y la aplicación. |
| domain.dart | Contiene el modelo de movimientos, validaciones y cálculos monetarios. |
| store.dart | Administra el almacenamiento, consultas, edición y eliminación de datos. |
| home.dart | Contiene la navegación principal y las cuatro secciones de la aplicación. |
| movement_form.dart | Contiene el formulario para registrar y editar movimientos. |
| domain_test.dart | Verifica las reglas de negocio y los cálculos. |
| store_test.dart | Verifica las operaciones y persistencia de Hive. |
| widget_test.dart | Verifica el registro y edición de movimientos desde la interfaz. |
| entorno.md | Documenta el entorno de desarrollo. |
| pruebas-manuales.md | Documenta las comprobaciones manuales. |
| pubspec.yaml | Define las dependencias y configuración del proyecto. |
| pubspec.lock | Conserva las versiones resueltas de las dependencias. |
| .gitignore | Define los archivos que no deben subirse al repositorio. |

### Arquitectura de la aplicación

La aplicación separa las reglas de negocio, el almacenamiento
y la interfaz gráfica para facilitar su mantenimiento y las
pruebas automatizadas.

El flujo de información es el siguiente:

```text
Interfaz gráfica
       ↓
FinanceStore
       ↓
Cajas Hive
       ↓
Notificación de cambios
       ↓
Actualización de la interfaz
```

Los cálculos y las validaciones principales se encuentran en
domain.dart, mientras que FinanceStore se encarga de administrar
los datos almacenados.

### Base de datos Hive

La aplicación utiliza dos cajas de Hive.

#### movements_v1

Almacena los movimientos financieros mediante claves enteras
generadas automáticamente por Hive.

Cada movimiento contiene:

| Dato | Tipo Dart | Descripción |
|---|---|---|
| id | int? | Identificador único asignado por Hive. |
| type | String | Tipo de movimiento: ingreso o gasto. |
| cents | int | Cantidad monetaria en centavos. |
| category | String | Categoría del movimiento. |
| date | DateTime | Fecha almacenada como texto ISO. |
| note | String | Descripción opcional. |

Los movimientos se almacenan como mapas utilizando toMap()
y se reconstruyen mediante fromMap(). El identificador se
obtiene de la clave externa de Hive.

Las operaciones principales son:

- add(): crea un movimiento con una nueva clave.
- get(): recupera un movimiento mediante su clave.
- put(): actualiza un movimiento conservando su clave.
- delete(): elimina un movimiento.

#### settings_v1

Almacena las configuraciones de la aplicación.

| Clave | Tipo de dato | Propósito |
|---|---|---|
| categories | List<String> | Almacena las categorías personalizadas. |
| budget:AAAA-MM | int | Almacena el presupuesto mensual en centavos. |

Por ejemplo, un presupuesto de $600.00 para diciembre de 2026
se almacena utilizando la clave budget:2026-12 y el valor 60000.

## 6. Análisis y pruebas automatizadas

### Análisis estático

Para verificar el código se utilizó el siguiente comando:

```bash
flutter analyze
```

Resultados reportados:

| Clasificación | Cantidad |
|---|---:|
| Errores | 0 |
| Advertencias | 0 |
| Observaciones informativas | 5 |

Las observaciones identificadas fueron:

| Archivo | Observación |
|---|---|
| lib/home.dart | deprecated_member_use |
| lib/main.dart | deprecated_member_use |
| lib/movement_form.dart | deprecated_member_use |
| test/widget_test.dart | deprecated_member_use |
| test/domain_test.dart | avoid_relative_lib_imports |

Cuatro observaciones están relacionadas con el uso de
package:flutter/material.dart, que el analizador de la versión
instalada identifica como obsoleto.

La observación restante está relacionada con el uso de una
ruta relativa para importar domain.dart desde las pruebas.

En la salida obtenida no se reportaron errores ni advertencias.
Las observaciones fueron clasificadas como informativas.

### Pruebas automatizadas

Para ejecutar todas las pruebas se utilizó:

```bash
flutter test
```

Resultado real obtenido:

```text
00:04 +8: All tests passed!
```

| Resultado | Cantidad |
|---|---:|
| Pruebas ejecutadas | 8 |
| Pruebas aprobadas | 8 |
| Pruebas fallidas | 0 |
| Porcentaje de aprobación | 100% |
| Tiempo reportado | 4 segundos |

Las pruebas verifican las reglas de negocio, los cálculos
monetarios, el almacenamiento local, la persistencia de los
datos y el registro y edición de movimientos desde la interfaz.

Las pruebas que utilizan Hive trabajan con directorios
temporales para evitar modificar los datos personales del usuario.

También se pueden ejecutar individualmente:

```bash
flutter test test/domain_test.dart
flutter test test/store_test.dart
flutter test test/widget_test.dart
```

## 7. Capturas de pantalla

Las siguientes capturas muestran las principales pantallas
de la aplicación. Se utilizan datos financieros ficticios
para proteger la privacidad del usuario.

### Inicio

Muestra los ingresos, gastos, balance mensual y los últimos
movimientos registrados.

![Pantalla de inicio](docs/capturas/inicio.png)

### Historial

Permite consultar, buscar, filtrar, editar y eliminar
movimientos financieros.

![Pantalla de historial](docs/capturas/historial.png)

### Presupuesto

Permite establecer un presupuesto mensual y consultar la
cantidad utilizada, disponible o excedida.

![Pantalla de presupuesto](docs/capturas/presupuesto.png)

### Reportes

Presenta la distribución de gastos por categoría y una
comparación con el mes anterior.

![Pantalla de reportes](docs/capturas/reportes.png)

### Formulario de movimientos

Permite registrar y editar ingresos y gastos mediante campos
validados antes de guardar la información.

![Formulario de movimientos](docs/capturas/formulario.png)

## 8. Limitaciones y mejoras futuras

### Limitaciones actuales

- Solo se utiliza la moneda USD.
- No existe sincronización entre dispositivos.
- No se realizan copias de seguridad en la nube.
- No existe integración con cuentas bancarias.
- No se pueden renombrar ni eliminar categorías.
- No se pueden exportar reportes en PDF o CSV.
- No se cuenta con un sistema de autenticación de usuarios.
- El presupuesto es general para cada mes y no por categoría.
- El aviso de presupuesto excedido se muestra en la sección
  de Presupuesto.
- La compatibilidad con otras plataformas no ha sido confirmada.

### Mejoras futuras

- Implementar un modo oscuro.
- Permitir la exportación de reportes en PDF y CSV.
- Incorporar copias de seguridad y restauración de datos.
- Añadir presupuestos individuales por categoría.
- Implementar recordatorios de pagos.
- Incorporar gráficas más detalladas.
- Permitir movimientos recurrentes.
- Añadir notificaciones al superar el presupuesto.
- Implementar protección mediante PIN o autenticación biométrica.
- Mejorar la accesibilidad y personalización de la interfaz.
- Actualizar las importaciones identificadas como obsoletas.

## 9. Créditos y fuentes de referencia

### Créditos

La aplicación fue desarrollada por Jazelis Marrero Negrón
como parte del curso COMP2850 – Mobile Computing.

Para el desarrollo se utilizó como referencia el material
educativo y los anexos de código proporcionados por el profesor
del curso.

Los archivos principales y las pruebas automatizadas se
implementaron siguiendo las instrucciones y ejemplos incluidos
en dichos anexos.

También se utilizó ChatGPT, de OpenAI, como herramienta de
asistencia para comprender el código, organizar los archivos,
identificar errores, explicar conceptos de Flutter y Dart,
y preparar la documentación del proyecto.

### Fuentes de referencia

- Flutter. Documentación oficial.
  https://docs.flutter.dev/

- Dart. Documentación oficial.
  https://dart.dev/guides

- Hive. Documentación del paquete.
  https://pub.dev/packages/hive

- Hive Flutter. Documentación del paquete.
  https://pub.dev/packages/hive_flutter

- Flutter. Introducción a las pruebas automatizadas.
  https://docs.flutter.dev/testing/overview

- Android Studio. Documentación oficial.
  https://developer.android.com/studio

- Git. Documentación oficial.
  https://git-scm.com/doc

- GitHub. Documentación oficial.
  https://docs.github.com/

- OpenAI. ChatGPT.
  https://chatgpt.com/

- Material educativo y anexos del curso COMP2850 –
  Mobile Computing.

## 10. Entrega del proyecto

| Recurso               | Enlace                                                                     |
|-----------------------|----------------------------------------------------------------------------|
| Repositorio de GitHub | [Finanzas personales](https://github.com/jmarrero3715/finanzas_personales) |
| Video demostrativo    | [video demonstrativo](https://drive.google.com/file/d/10-ybaETF4TWCNIEq7QwGjXa8ZhVWk4Gu/view?usp=sharing)              |

## 11. Privacidad y control de versiones

La aplicación almacena los datos financieros localmente en
el dispositivo. No requiere cuentas de usuario, contraseñas,
conexiones bancarias ni servicios externos.

El repositorio no debe contener información financiera real,
credenciales, contraseñas ni otros datos personales sensibles.

Se conservan los siguientes archivos y carpetas:

- Código fuente de la aplicación.
- Archivos de las plataformas.
- pubspec.yaml.
- pubspec.lock.
- Pruebas automatizadas.
- Documentación.
- Capturas con datos ficticios.
- README.md.
- .gitignore.

Los archivos generados automáticamente y las bases de datos
locales deben excluirse mediante .gitignore.

```gitignore
.dart_tool/
build/
*.hive
*.hive.lock
*.lock.hive
```

Las bases de datos temporales utilizadas durante las pruebas
no deben incluirse en el repositorio.

## Conclusión

El desarrollo de Mis finanzas permitió aplicar los conocimientos
adquiridos durante el curso Mobile Computing, incluyendo la
creación de interfaces gráficas, navegación entre pantallas,
validación de formularios, almacenamiento local y pruebas
automatizadas.

La aplicación ofrece una herramienta funcional para administrar
ingresos, gastos y presupuestos mensuales de manera sencilla,
organizada y sin necesidad de una conexión a Internet.

##