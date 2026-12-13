import 'package:flutter/material.dart';
import '../models/maintenance.dart';
import '../services/maintenance_service.dart';
import '../services/vehicle_service.dart';
import 'add_maintenance_screen.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() =>
      _MaintenanceScreenState();
}

class _MaintenanceScreenState
    extends State<MaintenanceScreen> {
  Future<void> addMaintenance() async {
    if (VehicleService.vehicles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Ajoutez d’abord un véhicule.',
          ),
        ),
      );
      return;
    }

    final maintenance = await Navigator.push<Maintenance>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AddMaintenanceScreen(),
      ),
    );

    if (maintenance != null && mounted) {
      setState(() {
        MaintenanceService.addMaintenance(maintenance);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maintenances = MaintenanceService.maintenances;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Entretien automobile'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(15),
            child: ListTile(
              leading: const Icon(
                Icons.payments,
                color: Colors.blue,
              ),
              title: const Text('Total des entretiens'),
              subtitle: Text(
                '${MaintenanceService.totalCost.toStringAsFixed(2)} \$',
              ),
            ),
          ),
          Expanded(
            child: maintenances.isEmpty
                ? const Center(
                    child: Text('Aucun entretien enregistré'),
                  )
                : ListView.builder(
                    itemCount: maintenances.length,
                    itemBuilder: (context, index) {
                      final item = maintenances[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 5,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.build,
                            color: Colors.blue,
                          ),
                          title: Text(item.description),
                          subtitle: Text(
                            '${item.vehicleName}\n'
                            '${item.date.day}/${item.date.month}/${item.date.year}\n'
                            '${item.cost.toStringAsFixed(2)} \$',
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              setState(() {
                                MaintenanceService
                                    .deleteMaintenance(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addMaintenance,
        child: const Icon(Icons.add),
      ),
    );
  }
}