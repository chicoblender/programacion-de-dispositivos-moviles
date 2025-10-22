import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // TODO: Implement refresh
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Actualizando datos...')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KPIs Section
            const Text(
              'Indicadores Clave (KPIs)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _buildKPICard(
                  'Tasa de Éxito',
                  '95%',
                  Icons.check_circle,
                  const Color(0xFF4CAF50),
                ),
                _buildKPICard(
                  'Tiempo Promedio',
                  '2.5h',
                  Icons.access_time,
                  const Color(0xFF2196F3),
                ),
                _buildKPICard(
                  'Ingresos Hoy',
                  'Bs. 1,250',
                  Icons.attach_money,
                  const Color(0xFFFF9800),
                ),
                _buildKPICard(
                  'Eficiencia',
                  '87%',
                  Icons.trending_up,
                  const Color(0xFF9C27B0),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Charts Section
            const Text(
              'Gráficos de Rendimiento',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildChartCard(
              context,
              'Entregas por Día',
              'Últimos 7 días',
              Icons.bar_chart,
              const Color(0xFF4CAF50),
            ),
            _buildChartCard(
              context,
              'Ingresos por Semana',
              'Últimas 4 semanas',
              Icons.trending_up,
              const Color(0xFF2196F3),
            ),
            _buildChartCard(
              context,
              'Rutas Más Utilizadas',
              'Análisis de rutas',
              Icons.route,
              const Color(0xFFFF9800),
            ),
            
            const SizedBox(height: 24),
            
            // Recent Activity
            const Text(
              'Actividad Reciente',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildActivityCard(
              'Entrega completada',
              'ENV-000001 entregado a María García',
              'Hace 5 minutos',
              Icons.check_circle,
              const Color(0xFF4CAF50),
            ),
            _buildActivityCard(
              'Nueva encomienda',
              'ENV-000015 registrada por Juan Pérez',
              'Hace 15 minutos',
              Icons.add_circle,
              const Color(0xFF2196F3),
            ),
            _buildActivityCard(
              'Vehículo en ruta',
              'VH-001 inició ruta hacia Santa Cruz',
              'Hace 30 minutos',
              Icons.local_shipping,
              const Color(0xFFFF9800),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKPICard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(BuildContext context, String title, String subtitle, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          // TODO: Navigate to detailed chart
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Abriendo $title...')),
          );
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[400],
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityCard(String title, String description, String time, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: color,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              time,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
