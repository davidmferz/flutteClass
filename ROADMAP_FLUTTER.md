# Roadmap de Aprendizaje Flutter

## Basado en el proyecto: Demo de Productos

Este roadmap descompone el código del proyecto en **7 niveles progresivos**.
Cada nivel tiene una explicación de los conceptos y un ejercicio práctico.

---

## Arquitectura del Proyecto

```
lib/
├── main.dart                    ← Punto de entrada (Nivel 1, 2, 5)
├── models/
│   └── producto.dart            ← Modelo de datos (Nivel 3)
├── services/
│   └── producto_service.dart    ← Lógica de negocio / datos (Nivel 4)
├── providers/
│   └── producto_provider.dart   ← Estado global con Provider (Nivel 5)
├── screens/
│   └── home_screen.dart         ← Pantalla principal (Nivel 6)
└── widgets/
    └── producto_card.dart       ← Widget reutilizable (Nivel 7)
```

**Flujo de datos:**
```
main.dart → HomeScreen → ProductoProvider → ProductoService → ProductoTest (modelo)
                ↑                |
                └────────────────┘  (notifyListeners actualiza la UI)
```

---

## NIVEL 1: Estructura básica de una app Flutter

### Conceptos
- `main()` es el punto de entrada de toda app Dart/Flutter
- `runApp()` arranca la aplicación
- `StatelessWidget`: widget que NO cambia después de construirse
- `MaterialApp`: configura tema, título y pantalla inicial

### Código a estudiar (`main.dart` - parte superior)
```dart
void main() {
  runApp(const MyApp());  // Arranca la app
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,       // Quita el banner "DEBUG"
      title: "Demo de productos",              // Título de la app
      theme: ThemeData(
        primarySwatch: Colors.indigo,          // Color principal
        useMaterial3: true                     // Usa Material Design 3
      ),
      home: const HomeScreen(),                // Pantalla inicial
    );
  }
}
```

### Ejercicio Práctico 1
**Objetivo:** Crear una app mínima que muestre un texto en pantalla.

```dart
// ejercicio_1.dart - Reemplaza temporalmente el contenido de main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MiPrimeraApp());
}

class MiPrimeraApp extends StatelessWidget {
  const MiPrimeraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Mi Primera App")),
        body: const Center(
          child: Text(
            "Hola Flutter!",
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
```

**Tareas:**
1. [ ] Ejecuta el código y observa el resultado
2. [ ] Cambia el texto "Hola Flutter!" por tu nombre
3. [ ] Cambia el color del AppBar usando `backgroundColor: Colors.red`
4. [ ] Agrega un segundo `Text` debajo usando un `Column` en lugar de solo `Center`

---

## NIVEL 2: StatefulWidget y setState

### Conceptos
- `StatefulWidget`: widget que SÍ puede cambiar su estado
- `State<>`: clase que mantiene el estado mutable
- `setState()`: le dice a Flutter "algo cambió, redibuja la pantalla"
- `FloatingActionButton`: botón flotante circular

### Código a estudiar (`main.dart` - clase MyHomePage)
```dart
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;  // ← Estado mutable

  void _incrementCounter() {
    setState(() {       // ← Notifica que el estado cambió
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Hola mundo:'),
            Text(
              '$_counter',  // ← Muestra el valor actual
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,  // ← Al presionar, incrementa
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

### Ejercicio Práctico 2
**Objetivo:** Crear un contador con botón de incrementar Y decrementar.

```dart
// ejercicio_2.dart
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ContadorApp()));

class ContadorApp extends StatefulWidget {
  const ContadorApp({super.key});
  @override
  State<ContadorApp> createState() => _ContadorAppState();
}

class _ContadorAppState extends State<ContadorApp> {
  int _numero = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contador Doble")),
      body: Center(
        child: Text('$_numero', style: const TextStyle(fontSize: 48)),
      ),
      // TODO: Completa lo siguiente
    );
  }
}
```

**Tareas:**
1. [ ] Agrega un `FloatingActionButton` que incremente `_numero`
2. [ ] Agrega un segundo botón que decremente (usa `floatingActionButtonLocation` y un `Row` o `Stack`)
3. [ ] Agrega un botón "Reset" que ponga el contador en 0
4. [ ] Cambia el color del texto: rojo si es negativo, verde si es positivo, negro si es 0
5. [ ] Investiga: ¿qué pasa si quitas `setState()`? ¿Por qué?

---

## NIVEL 3: Modelos de datos (Clases en Dart)

### Conceptos
- Las **clases** en Dart definen la estructura de tus datos
- `required`: el parámetro es obligatorio
- `final`: el valor no puede cambiar después de asignarse
- Constructores con parámetros nombrados `{}`

### Código a estudiar (`models/producto.dart`)
```dart
class ProductoTest {
  final String id;           // Identificador único
  final String nombre;       // Nombre del producto
  final double precio;       // Precio numérico con decimales
  final String descripcion;  // Texto descriptivo

  ProductoTest({
    required this.id,          // Obligatorio
    required this.nombre,      // Obligatorio
    required this.precio,      // Obligatorio
    required this.descripcion, // Obligatorio
  });
}
```

### Ejercicio Práctico 3
**Objetivo:** Crear un modelo y mostrar sus datos en pantalla.

```dart
// ejercicio_3.dart
import 'package:flutter/material.dart';

// PASO 1: Crea tu propio modelo
class Estudiante {
  final String nombre;
  final int edad;
  final String carrera;
  final double promedio;

  Estudiante({
    required this.nombre,
    required this.edad,
    required this.carrera,
    required this.promedio,
  });
}

void main() => runApp(const MaterialApp(home: EstudianteScreen()));

class EstudianteScreen extends StatelessWidget {
  const EstudianteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // PASO 2: Crea una instancia del modelo
    final alumno = Estudiante(
      nombre: "David",
      edad: 22,
      carrera: "Ingeniería",
      promedio: 9.2,
    );

    // PASO 3: Muestra los datos en pantalla
    return Scaffold(
      appBar: AppBar(title: const Text("Mi Perfil")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Nombre: ${alumno.nombre}", style: const TextStyle(fontSize: 20)),
            Text("Edad: ${alumno.edad}"),
            Text("Carrera: ${alumno.carrera}"),
            Text("Promedio: ${alumno.promedio}"),
          ],
        ),
      ),
    );
  }
}
```

**Tareas:**
1. [ ] Ejecuta el código y verifica que se muestran los datos
2. [ ] Crea una `List<Estudiante>` con 3 estudiantes y muéstralos con `ListView.builder`
3. [ ] Agrega un campo `bool aprobado` al modelo (aprobado si promedio >= 7.0)
4. [ ] Muestra un icono verde o rojo según si está aprobado

---

## NIVEL 4: Servicios y Asincronía (async/await)

### Conceptos
- `Future<T>`: representa un valor que estará disponible en el futuro
- `async`: marca una función como asíncrona
- `await`: espera a que un Future se complete
- `Future.delayed()`: simula un retraso (como una llamada a internet)
- Los **servicios** encapsulan la lógica de obtención de datos

### Código a estudiar (`services/producto_service.dart`)
```dart
class ProductoService {
  Future<List<ProductoTest>> obtenerProductos() async {
    // Simula 2 segundos de espera (como si fuera internet)
    await Future.delayed(const Duration(seconds: 2));

    // Retorna datos "hardcodeados" (simulando una API)
    return [
      ProductoTest(id: '1', nombre: 'Laptop Gamer', precio: 1200.0,
                   descripcion: 'Procesador rápido y tarjeta gráfica potente.'),
      ProductoTest(id: '2', nombre: 'Teclado Mecánico', precio: 85.50,
                   descripcion: 'Luces RGB y switches azules.'),
      ProductoTest(id: '3', nombre: 'Monitor 4K', precio: 300.0,
                   descripcion: 'Resolución ultra HD para diseño gráfico.'),
    ];
  }
}
```

### Ejercicio Práctico 4
**Objetivo:** Crear un servicio que simule cargar datos y mostrar un indicador de carga.

```dart
// ejercicio_4.dart
import 'package:flutter/material.dart';

// Modelo
class Tarea {
  final String titulo;
  final bool completada;
  Tarea({required this.titulo, required this.completada});
}

// Servicio (simula una API)
class TareaService {
  Future<List<Tarea>> obtenerTareas() async {
    await Future.delayed(const Duration(seconds: 2)); // Simula internet
    return [
      Tarea(titulo: "Aprender Flutter", completada: true),
      Tarea(titulo: "Crear mi primera app", completada: false),
      Tarea(titulo: "Subir a la Play Store", completada: false),
    ];
  }
}

void main() => runApp(const MaterialApp(home: TareaScreen()));

class TareaScreen extends StatefulWidget {
  const TareaScreen({super.key});
  @override
  State<TareaScreen> createState() => _TareaScreenState();
}

class _TareaScreenState extends State<TareaScreen> {
  List<Tarea> _tareas = [];
  bool _cargando = false;

  Future<void> _cargarTareas() async {
    setState(() => _cargando = true);

    final servicio = TareaService();
    final resultado = await servicio.obtenerTareas();

    setState(() {
      _tareas = resultado;
      _cargando = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _cargarTareas(); // Carga al iniciar
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Tareas")),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _tareas.length,
              itemBuilder: (context, i) {
                return ListTile(
                  title: Text(_tareas[i].titulo),
                  trailing: Icon(
                    _tareas[i].completada ? Icons.check_circle : Icons.circle_outlined,
                    color: _tareas[i].completada ? Colors.green : Colors.grey,
                  ),
                );
              },
            ),
    );
  }
}
```

**Tareas:**
1. [ ] Ejecuta el código, observa el indicador de carga durante 2 segundos
2. [ ] Agrega más tareas al servicio
3. [ ] Agrega un `FloatingActionButton` que recargue la lista (llame `_cargarTareas()` de nuevo)
4. [ ] Cambia el `Duration` a 5 segundos y observa cómo el `CircularProgressIndicator` dura más
5. [ ] Agrega manejo de errores con `try/catch` (simula un error con `throw Exception("Error de red")`)

---

## NIVEL 5: State Management con Provider

### Conceptos
- `ChangeNotifier`: clase que puede notificar a sus "oyentes" cuando cambia
- `notifyListeners()`: "avisa" a la UI que algo cambió
- `ChangeNotifierProvider`: registra un Provider en el árbol de widgets
- `MultiProvider`: permite registrar múltiples providers
- `Consumer<T>`: escucha cambios de un provider y reconstruye la UI
- `Provider.of<T>(context)`: accede al provider sin reconstruir

### Código a estudiar (`providers/producto_provider.dart`)
```dart
class ProductoProvider extends ChangeNotifier {
  final ProductoService _servicio = ProductoService();

  List<ProductoTest> _productos = [];    // Estado privado
  bool _cargando = false;                // Estado de carga

  // Getters públicos (la UI lee estos)
  List<ProductoTest> get productos => _productos;
  bool get cargando => _cargando;

  Future<void> cargarProductos() async {
    _cargando = true;
    notifyListeners();    // ← "Estoy cargando, muestra spinner"

    try {
      _productos = await _servicio.obtenerProductos();
    } catch (e) {
      print("Error cargando productos: $e");
    }

    _cargando = false;
    notifyListeners();    // ← "Terminé, muestra los datos"
  }
}
```

### Cómo se registra en `main.dart`:
```dart
return MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ProductoProvider()),
  ],
  child: MaterialApp(...),
);
```

### Ejercicio Práctico 5
**Objetivo:** Convertir el ejercicio 4 (Tareas) para usar Provider en lugar de setState.

```dart
// Archivo: lib/providers/tarea_provider.dart
import 'package:flutter/material.dart';

class Tarea {
  final String titulo;
  bool completada;
  Tarea({required this.titulo, this.completada = false});
}

class TareaProvider extends ChangeNotifier {
  final List<Tarea> _tareas = [];
  bool _cargando = false;

  List<Tarea> get tareas => _tareas;
  bool get cargando => _cargando;

  Future<void> cargarTareas() async {
    _cargando = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));
    _tareas.addAll([
      Tarea(titulo: "Aprender Dart"),
      Tarea(titulo: "Dominar Widgets"),
      Tarea(titulo: "Usar Provider"),
    ]);

    _cargando = false;
    notifyListeners();
  }

  void toggleTarea(int index) {
    _tareas[index].completada = !_tareas[index].completada;
    notifyListeners(); // ← Avisa a la UI que cambió
  }

  void agregarTarea(String titulo) {
    _tareas.add(Tarea(titulo: titulo));
    notifyListeners();
  }
}
```

**Tareas:**
1. [ ] Crea el provider arriba y regístralo en `main.dart` con `MultiProvider`
2. [ ] Crea una pantalla que use `Consumer<TareaProvider>` para mostrar las tareas
3. [ ] Implementa `toggleTarea` para marcar/desmarcar tareas al hacer tap
4. [ ] Agrega un `TextField` y botón para agregar nuevas tareas usando `agregarTarea`
5. [ ] Reflexiona: ¿por qué es mejor Provider que `setState` cuando la app crece?

---

## NIVEL 6: Screens (Pantallas completas)

### Conceptos
- `Scaffold`: estructura básica de una pantalla (AppBar, body, FAB)
- `initState()`: se ejecuta una sola vez cuando el widget se crea
- `WidgetsBinding.instance.addPostFrameCallback`: ejecuta código después del primer frame
- `Consumer<T>`: reconstruye solo la parte de UI que necesita actualizarse
- Manejo de 3 estados: cargando, vacío, con datos

### Código a estudiar (`screens/home_screen.dart`)
```dart
class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Carga datos DESPUÉS de que el widget esté listo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductoProvider>(context, listen: false).cargarProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Productos")),
      body: Consumer<ProductoProvider>(
        builder: (context, provider, child) {
          if (provider.cargando) {
            return const Center(child: CircularProgressIndicator()); // Estado: Cargando
          }
          if (provider.productos.isEmpty) {
            return const Center(child: Text("No hay productos"));    // Estado: Vacío
          }
          return ListView.builder(                                    // Estado: Con datos
            itemCount: provider.productos.length,
            itemBuilder: (context, index) {
              return ProductoCard(producto: provider.productos[index]);
            },
          );
        },
      ),
    );
  }
}
```

### Ejercicio Práctico 6
**Objetivo:** Crear una segunda pantalla y navegar entre pantallas.

```dart
// Crea un nuevo archivo: lib/screens/detalle_screen.dart
import 'package:flutter/material.dart';
import '../models/producto.dart';

class DetalleScreen extends StatelessWidget {
  final ProductoTest producto;

  const DetalleScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.nombre),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(producto.nombre,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text("Precio: \$${producto.precio.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22, color: Colors.green)),
            const SizedBox(height: 16),
            Text(producto.descripcion,
                style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
```

**Tareas:**
1. [ ] Crea el archivo `detalle_screen.dart` con el código de arriba
2. [ ] En `home_screen.dart`, envuelve `ProductoCard` con un `GestureDetector` o `InkWell`
3. [ ] Al hacer tap, navega con: `Navigator.push(context, MaterialPageRoute(builder: (_) => DetalleScreen(producto: prod)))`
4. [ ] Agrega un botón "Volver" en el detalle (Flutter lo agrega automáticamente, pero investiga `Navigator.pop`)
5. [ ] Agrega una imagen placeholder usando `Icon(Icons.laptop, size: 100)` en el detalle

---

## NIVEL 7: Widgets personalizados reutilizables

### Conceptos
- Separar la UI en widgets pequeños y reutilizables
- Pasar datos a widgets via constructor (`required this.producto`)
- `Card`: widget con sombra y bordes redondeados
- `Row`: widgets en fila horizontal
- `Column`: widgets en columna vertical
- `EdgeInsets`: márgenes y padding
- `TextStyle`: estilo de texto (tamaño, color, peso)

### Código a estudiar (`widgets/producto_card.dart`)
```dart
class ProductoCard extends StatelessWidget {
  final ProductoTest producto;  // ← Recibe datos por constructor

  const ProductoCard({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,                                              // Sombra
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16), // Márgenes
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,           // Alinea a la izquierda
          children: [
            Row(                                                  // Fila: nombre | precio
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(producto.nombre,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('\$${producto.precio.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 16, color: Colors.green,
                                           fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text(producto.descripcion,
                style: TextStyle(color: Colors.grey[600])),       // Descripción
          ],
        ),
      ),
    );
  }
}
```

### Ejercicio Práctico 7
**Objetivo:** Crear tus propios widgets reutilizables.

**Tareas:**
1. [ ] Crea un widget `ProductoCardMejorado` que agregue una imagen/icono a la izquierda
2. [ ] Agrega un botón "Agregar al carrito" dentro de la card
3. [ ] Crea un widget `BadgeDescuento` que muestre "10% OFF" en una esquina de la card
4. [ ] Crea un widget genérico `InfoCard` que reciba `titulo`, `subtitulo` y `icono` como parámetros
5. [ ] Usa `InfoCard` para mostrar información diferente (productos, usuarios, etc.)

---

## Resumen del Flujo Completo

```
┌─────────────────────────────────────────────────────────┐
│  1. main.dart                                           │
│     └─ runApp() arranca MyApp                           │
│     └─ MultiProvider registra ProductoProvider          │
│     └─ MaterialApp define tema y pantalla inicial       │
│                                                         │
│  2. HomeScreen (pantalla)                               │
│     └─ initState() → llama cargarProductos()            │
│     └─ Consumer escucha cambios del provider            │
│     └─ Muestra: spinner → lista vacía → lista llena     │
│                                                         │
│  3. ProductoProvider (estado)                            │
│     └─ Conecta con ProductoService                      │
│     └─ Guarda _productos y _cargando                    │
│     └─ notifyListeners() avisa a la UI                  │
│                                                         │
│  4. ProductoService (datos)                              │
│     └─ obtenerProductos() retorna Future<List>          │
│     └─ Simula delay de 2 segundos                       │
│                                                         │
│  5. ProductoTest (modelo)                               │
│     └─ Define: id, nombre, precio, descripcion          │
│                                                         │
│  6. ProductoCard (widget)                               │
│     └─ Recibe un ProductoTest                           │
│     └─ Muestra nombre, precio y descripción             │
└─────────────────────────────────────────────────────────┘
```

---

## Orden de estudio recomendado

| Orden | Nivel | Archivo | Concepto clave |
|-------|-------|---------|----------------|
| 1ro | Nivel 1 | `main.dart` (MyApp) | StatelessWidget, MaterialApp |
| 2do | Nivel 2 | `main.dart` (MyHomePage) | StatefulWidget, setState |
| 3ro | Nivel 3 | `models/producto.dart` | Clases, constructores |
| 4to | Nivel 4 | `services/producto_service.dart` | async/await, Future |
| 5to | Nivel 5 | `providers/producto_provider.dart` | Provider, ChangeNotifier |
| 6to | Nivel 6 | `screens/home_screen.dart` | Consumer, Navigator |
| 7mo | Nivel 7 | `widgets/producto_card.dart` | Widgets reutilizables |

---

## Proyecto Final Sugerido

Combina todos los niveles para crear una **app de lista de compras**:
1. Modelo: `ArticuloCompra` (nombre, cantidad, precio, comprado)
2. Servicio: `CompraService` que simule cargar artículos
3. Provider: `CompraProvider` con métodos para agregar, eliminar y marcar
4. Pantalla: lista de artículos con estados de carga
5. Widget: `ArticuloCard` reutilizable con checkbox
6. Navegación: pantalla de detalle y pantalla para agregar artículos
7. Extra: calcular el total de la compra y mostrarlo en el AppBar
