import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/producto_provider.dart';
import '../widgets/producto_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Ejecutar la carga de datos apenas se construye el widget
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductoProvider>(context, listen: false).cargarProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Productos"),
        backgroundColor: Colors.indigo,
      ),
      // Usamos Consumer para escuchar cambios SOLO en esta parte
      body: Consumer<ProductoProvider>(
        builder: (context, provider, child) {
          // Caso 1: Cargando
          if (provider.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          // Caso 2: Lista Vacía (Opcional pero recomendado)
          if (provider.productos.isEmpty) {
            return const Center(child: Text("No hay productos disponibles"));
          }

          // Caso 3: Mostrar Lista
          return ListView.builder(
            itemCount: provider.productos.length,
            itemBuilder: (context, index) {
              final prod = provider.productos[index];
              return ProductoCard(producto: prod);
            },
          );
        },
      ),
    );
  }
}
