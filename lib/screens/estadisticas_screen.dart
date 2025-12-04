import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/compras_provider.dart';
import 'package:intl/intl.dart';

class EstadisticasScreen extends StatefulWidget {
  const EstadisticasScreen({super.key});

  @override
  State<EstadisticasScreen> createState() => _EstadisticasScreenState();
}

class _EstadisticasScreenState extends State<EstadisticasScreen> {
  DateTime _mesSeleccionado = DateTime.now();

  void _cambiarMes(int cambio) {
    setState(() {
      _mesSeleccionado = DateTime(
        _mesSeleccionado.year,
        _mesSeleccionado.month + cambio,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final mesFormatter = DateFormat('MMMM yyyy', 'es');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Consumer<ComprasProvider>(
        builder: (context, comprasProvider, child) {
          final totalGastado = comprasProvider.getTotalGastado(_mesSeleccionado);
          final porcentajeNecesarias = comprasProvider.getPorcentajeNecesarias(_mesSeleccionado);
          final estadisticas = comprasProvider.getEstadisticasPorCategoria(_mesSeleccionado);
          final comprasMes = comprasProvider.getComprasPorMes(_mesSeleccionado);

          return SingleChildScrollView(
            child: Column(
              children: [
                // Selector de mes
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.green[50],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => _cambiarMes(-1),
                      ),
                      Text(
                        mesFormatter.format(_mesSeleccionado),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: _mesSeleccionado.month < DateTime.now().month ||
                                _mesSeleccionado.year < DateTime.now().year
                            ? () => _cambiarMes(1)
                            : null,
                      ),
                    ],
                  ),
                ),
                
                // Resumen
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildStatCard(
                        'Total Gastado',
                        NumberFormat.currency(symbol: '\$', decimalDigits: 2)
                            .format(totalGastado),
                        Icons.attach_money,
                        Colors.blue,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Compras Necesarias',
                        '${porcentajeNecesarias.toStringAsFixed(1)}%',
                        Icons.check_circle,
                        Colors.green,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Total de Compras',
                        '${comprasMes.length}',
                        Icons.shopping_cart,
                        Colors.orange,
                      ),
                    ],
                  ),
                ),

                // Gráfico de categorías
                if (estadisticas.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Gastos por Categoría',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 300,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: PieChart(
                        PieChartData(
                          sections: _buildPieChartSections(estadisticas),
                          sectionsSpace: 2,
                          centerSpaceRadius: 40,
                        ),
                      ),
                    ),
                  ),
                  
                  // Leyenda
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: estadisticas.entries.map((entry) {
                        final color = _getCategoryColor(
                          estadisticas.keys.toList().indexOf(entry.key),
                        );
                        return Chip(
                          avatar: CircleAvatar(
                            backgroundColor: color,
                          ),
                          label: Text(
                            '${entry.key}: ${NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(entry.value)}',
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ] else
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.bar_chart,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No hay datos para este mes',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections(Map<String, double> data) {
    final total = data.values.fold(0.0, (sum, value) => sum + value);
    final entries = data.entries.toList();

    return List.generate(entries.length, (index) {
      final entry = entries[index];
      final percentage = (entry.value / total) * 100;
      
      return PieChartSectionData(
        color: _getCategoryColor(index),
        value: entry.value,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    });
  }

  Color _getCategoryColor(int index) {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.amber,
    ];
    return colors[index % colors.length];
  }
}
