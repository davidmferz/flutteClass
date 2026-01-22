import 'dart:async';
import 'package:base/models/producto.dart';

class ProductoService {
  // Simulamos una llamada a API
  Future<List<ProductoTest>> obtenerProductos() async {
    // Esperamos 2 segundos para simular internet lento
    await Future.delayed(const Duration(seconds: 2));

    return [
      ProductoTest(
        id: '1',
        nombre: 'Laptop Gamer',
        precio: 1200.0,
        descripcion: 'Procesador rápido y tarjeta gráfica potente.',
      ),
      ProductoTest(
        id: '2',
        nombre: 'Teclado Mecánico',
        precio: 85.50,
        descripcion: 'Luces RGB y switches azules.',
      ),
      ProductoTest(
        id: '3',
        nombre: 'Monitor 4K',
        precio: 300.0,
        descripcion: 'Resolución ultra HD para diseño gráfico.',
      ),
    ];
  }
}
