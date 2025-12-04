import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductoAPI {
  final String nombre;
  final String marca;
  final String categoria;
  final String imagenUrl;
  final double huellaCarbono;
  final bool esEcologico;
  final String? informacionNutricional;

  ProductoAPI({
    required this.nombre,
    required this.marca,
    required this.categoria,
    required this.imagenUrl,
    required this.huellaCarbono,
    required this.esEcologico,
    this.informacionNutricional,
  });
}

class APIService {
  static const String _baseUrl = 'https://world.openfoodfacts.org/api/v2';

  // Buscar producto por código de barras
  Future<ProductoAPI?> buscarProductoPorCodigo(String codigoBarras) async {
    try {
      final url = Uri.parse('$_baseUrl/product/$codigoBarras');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['status'] == 1 && data['product'] != null) {
          final producto = data['product'];
          
          // Calcular huella de carbono aproximada basada en categoría
          double huellaCarbono = _calcularHuellaCarbono(producto);
          
          // Determinar si es ecológico
          bool esEcologico = _esProductoEcologico(producto);

          return ProductoAPI(
            nombre: producto['product_name'] ?? 'Producto sin nombre',
            marca: producto['brands'] ?? 'Marca desconocida',
            categoria: producto['categories'] ?? 'Sin categoría',
            imagenUrl: producto['image_url'] ?? '',
            huellaCarbono: huellaCarbono,
            esEcologico: esEcologico,
            informacionNutricional: _obtenerInfoNutricional(producto),
          );
        }
      }
      return null;
    } catch (e) {
      print('Error al buscar producto: $e');
      return null;
    }
  }

  // Buscar productos por nombre
  Future<List<ProductoAPI>> buscarProductosPorNombre(String nombre) async {
    try {
      final url = Uri.parse('$_baseUrl/search?search_terms=$nombre&page_size=10');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final productos = <ProductoAPI>[];

        if (data['products'] != null) {
          for (var producto in data['products']) {
            double huellaCarbono = _calcularHuellaCarbono(producto);
            bool esEcologico = _esProductoEcologico(producto);

            productos.add(ProductoAPI(
              nombre: producto['product_name'] ?? 'Producto sin nombre',
              marca: producto['brands'] ?? 'Marca desconocida',
              categoria: producto['categories'] ?? 'Sin categoría',
              imagenUrl: producto['image_url'] ?? '',
              huellaCarbono: huellaCarbono,
              esEcologico: esEcologico,
              informacionNutricional: _obtenerInfoNutricional(producto),
            ));
          }
        }
        return productos;
      }
      return [];
    } catch (e) {
      print('Error al buscar productos: $e');
      return [];
    }
  }

  // Calcular huella de carbono aproximada
  double _calcularHuellaCarbono(Map<String, dynamic> producto) {
    // Valores aproximados en kg CO2 por kg de producto
    final categorias = producto['categories']?.toString().toLowerCase() ?? '';
    
    if (categorias.contains('carne') || categorias.contains('meat')) {
      return 27.0; // Carne de res
    } else if (categorias.contains('lácteos') || categorias.contains('dairy')) {
      return 3.2; // Productos lácteos
    } else if (categorias.contains('pescado') || categorias.contains('fish')) {
      return 5.1;
    } else if (categorias.contains('frutas') || categorias.contains('fruits')) {
      return 0.9;
    } else if (categorias.contains('vegetales') || categorias.contains('vegetables')) {
      return 0.4;
    } else if (categorias.contains('cereales') || categorias.contains('grains')) {
      return 1.1;
    } else {
      return 2.5; // Promedio general
    }
  }

  // Determinar si el producto es ecológico
  bool _esProductoEcologico(Map<String, dynamic> producto) {
    final labels = producto['labels']?.toString().toLowerCase() ?? '';
    final categories = producto['categories']?.toString().toLowerCase() ?? '';
    
    return labels.contains('organic') ||
           labels.contains('ecológico') ||
           labels.contains('bio') ||
           labels.contains('fair trade') ||
           labels.contains('comercio justo') ||
           categories.contains('organic') ||
           categories.contains('ecológico');
  }

  // Obtener información nutricional resumida
  String? _obtenerInfoNutricional(Map<String, dynamic> producto) {
    final nutriments = producto['nutriments'];
    if (nutriments == null) return null;

    final info = StringBuffer();
    
    if (nutriments['energy-kcal_100g'] != null) {
      info.writeln('Energía: ${nutriments['energy-kcal_100g']} kcal/100g');
    }
    if (nutriments['proteins_100g'] != null) {
      info.writeln('Proteínas: ${nutriments['proteins_100g']}g/100g');
    }
    if (nutriments['carbohydrates_100g'] != null) {
      info.writeln('Carbohidratos: ${nutriments['carbohydrates_100g']}g/100g');
    }
    if (nutriments['fat_100g'] != null) {
      info.writeln('Grasas: ${nutriments['fat_100g']}g/100g');
    }

    return info.isEmpty ? null : info.toString();
  }

  // Obtener estadísticas de impacto ambiental
  Future<Map<String, dynamic>> obtenerEstadisticasAmbientales(
      List<String> categorias) async {
    // Simulación de cálculo de impacto ambiental
    double totalCO2 = 0;
    int productosEcologicos = 0;

    for (var categoria in categorias) {
      if (categoria.toLowerCase().contains('necesaria')) {
        totalCO2 += 2.0;
      } else {
        totalCO2 += 5.0;
      }
    }

    return {
      'co2_total': totalCO2,
      'productos_ecologicos': productosEcologicos,
      'ahorro_potencial': totalCO2 * 0.3, // 30% de ahorro potencial
    };
  }
}
