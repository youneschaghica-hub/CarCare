import 'package:flutter/material.dart';
import '../models/maintenance.dart';
import '../models/vehicle.dart';
import '../services/vehicle_service.dart';

class AddMaintenanceScreen extends StatefulWidget {
  const AddMaintenanceScreen({super.key});

  @override
  State<AddMaintenanceScreen> createState() =>
      _AddMaintenanceScreenState();
}

class _AddMaintenanceScreenState
    extends State<AddMaintenanceScreen> {
  final _formKey = GlobalKey<FormState>();

  final descriptionController = TextEditingController();
  final costController = TextEditingController();

  Vehicle? selectedVehicle;

  @override
  void dispose() {
    descriptionController.dispose();
    costController.dispose();
    super.dispose();
  }

  void saveMaintenance() {
    if (_formKey.currentState!.validate()) {
      final maintenance = Maintenance(
        vehicleName:
            '${selectedVehicle!.brand} ${selectedVehicle!.model}',
        description: descriptionController.text.trim(),
        cost: double.parse(
          costController.text.trim().replaceAll(',', '.'),
        ),
        date: DateTime.now(),
      );

      Navigator.pop(context, maintenance);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un entretien'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<Vehicle>(
                decoration: const InputDecoration(
                  labelText: 'Véhicule',
                  border: OutlineInputBorder(),
                ),
                items: VehicleService.vehicles.map((vehicle) {
                  return DropdownMenuItem<Vehicle>(
                    value: vehicle,
                    child: Text(
                      '${vehicle.brand} ${vehicle.model}',
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedVehicle = value;
                  });
                },
                validator: (value) => value == null
                    ? 'Sélectionnez un véhicule'
                    : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Type d’entretien',
                  hintText: 'Exemple : Vidange',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Entrez une description'
                        : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: costController,
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Coût en dollars',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final cost = double.tryParse(
                    (value ?? '').trim().replaceAll(',', '.'),
                  );

                  if (cost == null ||
                      !cost.isFinite ||
                      cost < 0) {
                    return 'Coût invalide';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                onPressed: saveMaintenance,
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}