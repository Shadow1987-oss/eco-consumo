import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/compras_provider.dart';
import '../providers/auth_provider.dart';
import '../models/compra.dart';
import 'scanner_screen.dart';

class AgregarCompraScreen extends StatefulWidget {
  const AgregarCompraScreen({super.key});

  @override
  State<AgregarCompraScreen> createState() => _AgregarCompraScreenState();
}

class _AgregarCompraScreenState extends State<AgregarCompraScreen> {
  final _formKey = GlobalKey<FormState>();
  final _productoController = TextEditingController();
  final _precioController = TextEditingController();
  final _notasController = TextEditingController();
  
  String _categoriaSeleccionada = 'Alimentos';
  bool _esNecesaria = true;

  final List<String> _categorias = [
    'Alimentos',
    'Ropa',
    'Electrónica',
    'Hogar',
    'Transporte',
    'Entretenimiento',
    'Salud',
    'Educación',
    'Otro',
  ];

  @override
  void dispose() {
    _productoController.dispose();
    _precioController.dispose();
    _notasController.dispose();
    super.dispose();
  }

  Future<void> _guardarCompra() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final comprasProvider = Provider.of<ComprasProvider>(context, listen: false);

    if (authProvider.usuarioActual == null) return;

    final nuevaCompra = Compra(
      usuarioId: authProvider.usuarioActual!.id!,
      producto: _productoController.text.trim(),
      categoria: _categoriaSeleccionada,
      precio: double.parse(_precioController.text),
      esNecesaria: _esNecesaria,
      notas: _notasController.text.trim().isEmpty 
          ? null 
          : _notasController.text.trim(),
    );

    await comprasProvider.agregarCompra(nuevaCompra);

    if (!mounted) return;

    Navigator.pop(context);
    
    final puntos = _esNecesaria ? 10 : -5;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _esNecesaria
              ? '¡Compra registrada! +$puntos puntos'
              : 'Compra registrada. $puntos puntos',
        ),
        backgroundColor: _esNecesaria ? Colors.green : Colors.orange,
      ),
    );
  }

  Future<void> _escanearCodigoBarras() async {
    final resultado = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const ScannerScreen(),
      ),
    );

    if (resultado != null) {
      if (resultado['manual'] == true) {
        // Usuario eligió ingresar manualmente después de escanear
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ingresa los datos del producto manualmente'),
          ),
        );
      } else {
        // Producto encontrado, llenar el formulario
        setState(() {
          _productoController.text = resultado['nombre'] ?? '';
          _categoriaSeleccionada = _mapearCategoria(resultado['categoria'] ?? 'Otro');
          if (resultado['precio'] != null && resultado['precio'] > 0) {
            _precioController.text = resultado['precio'].toString();
          }
          // Productos ecológicos se consideran necesarios
          _esNecesaria = resultado['esEcologico'] ?? true;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Producto encontrado: ${resultado['nombre']}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  String _mapearCategoria(String categoriaAPI) {
    final categoriaLower = categoriaAPI.toLowerCase();
    
    if (categoriaLower.contains('alimento') || 
        categoriaLower.contains('food') ||
        categoriaLower.contains('bebida')) {
      return 'Alimentos';
    } else if (categoriaLower.contains('ropa') || 
               categoriaLower.contains('clothing')) {
      return 'Ropa';
    } else if (categoriaLower.contains('electr')) {
      return 'Electrónica';
    } else if (categoriaLower.contains('hogar') || 
               categoriaLower.contains('home')) {
      return 'Hogar';
    } else if (categoriaLower.contains('salud') || 
               categoriaLower.contains('health')) {
      return 'Salud';
    }
    
    return 'Otro';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Compra'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Botón de escaneo de código de barras
              Card(
                elevation: 4,
                child: InkWell(
                  onTap: _escanearCodigoBarras,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.qr_code_scanner,
                          size: 32,
                          color: Colors.green[700],
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Escanear Código de Barras',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              const Text(
                'O ingresa manualmente:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _productoController,
                decoration: const InputDecoration(
                  labelText: 'Producto',
                  prefixIcon: Icon(Icons.shopping_bag),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa el nombre del producto';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _categoriaSeleccionada,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                items: _categorias.map((categoria) {
                  return DropdownMenuItem(
                    value: categoria,
                    child: Text(categoria),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _categoriaSeleccionada = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _precioController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Precio',
                  prefixIcon: Icon(Icons.attach_money),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa el precio';
                  }
                  final precio = double.tryParse(value);
                  if (precio == null || precio <= 0) {
                    return 'Por favor ingresa un precio válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notasController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Notas (opcional)',
                  prefixIcon: Icon(Icons.note),
                  border: OutlineInputBorder(),
                  hintText: 'Agrega notas sobre esta compra',
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  children: [
                    const Text(
                      '¿Esta compra fue necesaria?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<bool>(
                            title: const Text('Sí, necesaria'),
                            subtitle: const Text('+10 puntos'),
                            value: true,
                            groupValue: _esNecesaria,
                            activeColor: Colors.green,
                            onChanged: (value) {
                              setState(() {
                                _esNecesaria = value!;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<bool>(
                            title: const Text('No necesaria'),
                            subtitle: const Text('-5 puntos'),
                            value: false,
                            groupValue: _esNecesaria,
                            activeColor: Colors.orange,
                            onChanged: (value) {
                              setState(() {
                                _esNecesaria = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardarCompra,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Guardar Compra',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
