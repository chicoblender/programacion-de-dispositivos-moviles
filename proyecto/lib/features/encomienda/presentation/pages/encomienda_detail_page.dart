import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EncomiendaDetailPage extends ConsumerWidget {
  final String encomiendaId;
  
  const EncomiendaDetailPage({
    super.key,
    required this.encomiendaId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles de Encomienda'),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Implement share
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Compartir en desarrollo')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Implement more options
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF4CAF50).withOpacity(0.3)),
                          ),
                          child: const Text(
                            'ENTREGADO',
                            style: TextStyle(
                              color: Color(0xFF4CAF50),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          encomiendaId,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Progreso de Entrega',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildProgressStep('Registrado', true, 'Hoy 09:00'),
                    _buildProgressStep('En Tránsito', true, 'Hoy 10:30'),
                    _buildProgressStep('En Reparto', true, 'Hoy 14:15'),
                    _buildProgressStep('Entregado', true, 'Hoy 16:45'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Remitente Info
            _buildInfoCard(
              'Remitente',
              Icons.person_outline,
              [
                'Juan Pérez',
                '+591 70123456',
                'Av. 16 de Julio #1234, La Paz',
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Destinatario Info
            _buildInfoCard(
              'Destinatario',
              Icons.person_outline,
              [
                'María García',
                '+591 70123456',
                'Av. Cañoto #5678, Santa Cruz',
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Carga Info
            _buildInfoCard(
              'Información de Carga',
              Icons.inventory_2_outlined,
              [
                'Peso: 2.5 kg',
                'Volumen: 0.5 m³',
                'Tipo: Normal',
                'Tarifa: Bs. 45.00',
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Tracking Info
            _buildInfoCard(
              'Seguimiento',
              Icons.location_on_outlined,
              [
                'Vehículo: VH-001',
                'Repartidor: Carlos López',
                'Última ubicación: Santa Cruz Centro',
                'Tiempo estimado: 30 min',
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  // TODO: Implement QR scan
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Escanear QR en desarrollo')),
                  );
                },
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text('Escanear QR'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement call
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Llamar en desarrollo')),
                  );
                },
                icon: const Icon(Icons.phone),
                label: const Text('Llamar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressStep(String title, bool isCompleted, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isCompleted ? const Color(0xFF4CAF50) : Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: isCompleted ? FontWeight.w600 : FontWeight.normal,
                    color: isCompleted ? const Color(0xFF4CAF50) : Colors.grey[600],
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, IconData icon, List<String> items) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF1976D2)),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                item,
                style: TextStyle(
                  color: Colors.grey[700],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}

