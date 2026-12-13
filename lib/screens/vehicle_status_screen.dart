import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../services/vehicle_service.dart';

class VehicleStatusScreen extends StatefulWidget {
  const VehicleStatusScreen({super.key});

  @override
  State<VehicleStatusScreen> createState() =>
      _VehicleStatusScreenState();
}

class _VehicleStatusScreenState
    extends State<VehicleStatusScreen> {
  Vehicle? selectedVehicle;

  final components = <String, IconData>{
    'Pneus': Icons.tire_repair,
    'Freins': Icons.warning,
    'Batterie': Icons.battery_charging_full,
    'Huile moteur': Icons.oil_barrel,
    'Liquide de refroidissement': Icons.water_drop,
  };

  final options = [
    'Non vérifié',
    'Bon état',
    'À surveiller',
    'À remplacer',
  ];

  Color statusColor(String status) {
    switch (status) {
      case 'Bon état':
        return Colors.green;
      case 'À surveiller':
        return Colors.orange;
      case 'À remplacer':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = VehicleService.vehicles;

    final Vehicle? vehicle = vehicles.isEmpty
        ? null
        : vehicles.contains(selectedVehicle)
            ? selectedVehicle
            : vehicles.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('État du véhicule'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: vehicle == null
          ? const Center(
              child: Text('Ajoutez d’abord un véhicule'),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Sélectionner un véhicule',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                DropdownButton<Vehicle>(
                  value: vehicle,
                  isExpanded: true,
                  items: vehicles.map((item) {
                    return DropdownMenuItem<Vehicle>(
                      value: item,
                      child: Text(
                        '${item.brand} ${item.model}',
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedVehicle = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
                ...components.entries.map((component) {
                  final status = VehicleService.getStatus(
                    vehicle,
                    component.key,
                  );

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                component.value,
                                color: Colors.blue,
                                size: 35,
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Text(
                                  component.key,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          DropdownButton<String>(
                            value: status,
                            isExpanded: true,
                            style: TextStyle(
                              color: statusColor(status),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            items: options.map((option) {
                              return DropdownMenuItem<String>(
                                value: option,
                                child: Text(option),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  VehicleService.setStatus(
                                    vehicle,
                                    component.key,
                                    value,
                                  );
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
    );
  }
}