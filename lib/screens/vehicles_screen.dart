import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../services/vehicle_service.dart';
import 'add_vehicle_screen.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  Future<void> addVehicle() async {
    final vehicle = await Navigator.push<Vehicle>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddVehicleScreen(),
      ),
    );

    if (vehicle != null && mounted) {
      setState(() {
        VehicleService.addVehicle(vehicle);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = VehicleService.vehicles;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes véhicules'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: vehicles.isEmpty
          ? const Center(
              child: Text('Aucun véhicule enregistré'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: vehicles.length,
              itemBuilder: (context, index) {
                final vehicle = vehicles[index];

                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.directions_car,
                      color: Colors.blue,
                      size: 40,
                    ),
                    title: Text(
                      '${vehicle.brand} ${vehicle.model}',
                    ),
                    subtitle: Text(
                      '${vehicle.year} - ${vehicle.mileage} km',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          VehicleService.deleteVehicle(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: addVehicle,
        child: const Icon(Icons.add),
      ),
    );
  }
}