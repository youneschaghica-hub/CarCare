import 'package:flutter/material.dart';
import '../models/vehicle.dart';

class AddVehicleScreen extends StatefulWidget {
  final Vehicle? vehicle;

  const AddVehicleScreen({super.key, this.vehicle});

  @override
  State<AddVehicleScreen> createState() =>
      _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();

  final brandController = TextEditingController();
  final modelController = TextEditingController();
  final yearController = TextEditingController();
  final mileageController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.vehicle != null) {
      brandController.text = widget.vehicle!.brand;
      modelController.text = widget.vehicle!.model;
      yearController.text = widget.vehicle!.year.toString();
      mileageController.text = widget.vehicle!.mileage.toString();
    }
  }

  @override
  void dispose() {
    brandController.dispose();
    modelController.dispose();
    yearController.dispose();
    mileageController.dispose();
    super.dispose();
  }

  void saveVehicle() {
    if (_formKey.currentState!.validate()) {
      final vehicle = Vehicle(
        brand: brandController.text.trim(),
        model: modelController.text.trim(),
        year: int.parse(yearController.text.trim()),
        mileage: int.parse(mileageController.text.trim()),
      );

      Navigator.pop(context, vehicle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.vehicle == null
              ? 'Ajouter un véhicule'
              : 'Modifier un véhicule',
        ),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: brandController,
                decoration: const InputDecoration(
                  labelText: 'Marque',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Entrez la marque'
                        : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: modelController,
                decoration: const InputDecoration(
                  labelText: 'Modèle',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Entrez le modèle'
                        : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: yearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Année',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final year = int.tryParse(value?.trim() ?? '');

                  if (year == null ||
                      year < 1886 ||
                      year > DateTime.now().year + 1) {
                    return 'Année invalide';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: mileageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Kilométrage',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final km = int.tryParse(value?.trim() ?? '');

                  if (km == null || km < 0) {
                    return 'Kilométrage invalide';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                onPressed: saveVehicle,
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