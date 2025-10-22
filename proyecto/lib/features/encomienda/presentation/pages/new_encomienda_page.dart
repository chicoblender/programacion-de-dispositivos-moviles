import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class NewEncomiendaPage extends ConsumerStatefulWidget {
  const NewEncomiendaPage({super.key});

  @override
  ConsumerState<NewEncomiendaPage> createState() => _NewEncomiendaPageState();
}

class _NewEncomiendaPageState extends ConsumerState<NewEncomiendaPage> {
  final _formKey = GlobalKey<FormState>();
  final _remitenteNombreController = TextEditingController();
  final _remitenteTelefonoController = TextEditingController();
  final _remitenteDireccionController = TextEditingController();
  final _destinatarioNombreController = TextEditingController();
  final _destinatarioTelefonoController = TextEditingController();
  final _destinatarioDireccionController = TextEditingController();
  final _pesoController = TextEditingController();
  final _volumenController = TextEditingController();
  final _destinoController = TextEditingController();
  final _observacionesController = TextEditingController();

  String _tipoCarga = 'Normal';
  double _tarifaCalculada = 0.0;

  @override
  void dispose() {
    _remitenteNombreController.dispose();
    _remitenteTelefonoController.dispose();
    _remitenteDireccionController.dispose();
    _destinatarioNombreController.dispose();
    _destinatarioTelefonoController.dispose();
    _destinatarioDireccionController.dispose();
    _pesoController.dispose();
    _volumenController.dispose();
    _destinoController.dispose();
    _observacionesController.dispose();
    super.dispose();
  }

  void _calcularTarifa() {
    final peso = double.tryParse(_pesoController.text) ?? 0.0;
    final volumen = double.tryParse(_volumenController.text) ?? 0.0;
    
    // Fórmula simple de cálculo de tarifa
    double tarifaBase = 5.0;
    double tarifaPeso = peso * 2.0;
    double tarifaVolumen = volumen * 10.0;
    double factorTipo = _tipoCarga == 'Frágil' ? 1.5 : 
                      _tipoCarga == 'Perecedera' ? 1.3 : 1.0;
    
    setState(() {
      _tarifaCalculada = (tarifaBase + tarifaPeso + tarifaVolumen) * factorTipo;
    });
  }

  void _guardarEncomienda() {
    if (_formKey.currentState!.validate()) {
      _calcularTarifa();
      
      // TODO: Implementar guardado real
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Encomienda guardada. Tarifa: Bs. ${_tarifaCalculada.toStringAsFixed(2)}'),
          backgroundColor: const Color(0xFF4CAF50),
        ),
      );
      
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva Encomienda'),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _guardarEncomienda,
            child: const Text(
              'Guardar',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Remitente Section
              _buildSectionTitle('Remitente', Icons.person_outline),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _remitenteNombreController,
                label: 'Nombre completo',
                icon: Icons.person,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _remitenteTelefonoController,
                label: 'Teléfono',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _remitenteDireccionController,
                label: 'Dirección',
                icon: Icons.location_on,
                maxLines: 2,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              
              const SizedBox(height: 24),
              
              // Destinatario Section
              _buildSectionTitle('Destinatario', Icons.person_outline),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _destinatarioNombreController,
                label: 'Nombre completo',
                icon: Icons.person,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _destinatarioTelefonoController,
                label: 'Teléfono',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _destinatarioDireccionController,
                label: 'Dirección',
                icon: Icons.location_on,
                maxLines: 2,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              
              const SizedBox(height: 24),
              
              // Carga Section
              _buildSectionTitle('Información de Carga', Icons.inventory_2_outlined),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _pesoController,
                      label: 'Peso (kg)',
                      icon: Icons.fitness_center,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => _calcularTarifa(),
                      validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _volumenController,
                      label: 'Volumen (m³)',
                      icon: Icons.crop_free,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => _calcularTarifa(),
                      validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _destinoController,
                label: 'Destino',
                icon: Icons.place,
                validator: (value) => value?.isEmpty == true ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 12),
              _buildDropdownField(
                value: _tipoCarga,
                label: 'Tipo de Carga',
                icon: Icons.category,
                items: ['Normal', 'Frágil', 'Perecedera', 'Peligrosa'],
                onChanged: (value) {
                  setState(() {
                    _tipoCarga = value!;
                  });
                  _calcularTarifa();
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _observacionesController,
                label: 'Observaciones',
                icon: Icons.note,
                maxLines: 3,
              ),
              
              const SizedBox(height: 24),
              
              // Tarifa Section
              if (_tarifaCalculada > 0)
                Card(
                  color: const Color(0xFF4CAF50).withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tarifa Calculada',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Bs. ${_tarifaCalculada.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4CAF50),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Peso: ${_pesoController.text} kg × Bs. 2.00\n'
                          'Volumen: ${_volumenController.text} m³ × Bs. 10.00\n'
                          'Tipo: $_tipoCarga (${_tipoCarga == 'Frágil' ? '1.5x' : _tipoCarga == 'Perecedera' ? '1.3x' : '1.0x'})',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF1976D2)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildDropdownField({
    required String value,
    required String label,
    required IconData icon,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}

