import 'package:base/models/producto.dart';
import 'package:flutter/material.dart';
import '../services/producto_service.dart';

class ProductoProvider extends ChangeNotifier {
  // Conectamos con el servicio
  final ProductoService _servicio = ProductoService();

  // Variables de estado
  List<ProductoTest> _productos = [];
  bool _cargando = false;

  // Getters para leer los datos desde la UI
  List<ProductoTest> get productos => _productos;
  bool get cargando => _cargando;

  // Función para pedir los datos
  Future<void> cargarProductos() async {
    _cargando = true;
    notifyListeners(); // 1. Avisa: "Empecé a cargar"

    try {
      _productos = await _servicio.obtenerProductos();
    } catch (e) {
      // Aquí podrías manejar errores si la API falla
      print("Error cargando productos: $e");
    }

    _cargando = false;
    notifyListeners(); // 2. Avisa: "Terminé, actualicen la pantalla"
  }
}
