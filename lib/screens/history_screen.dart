import 'package:flutter/material.dart';
import '../services/maintenance_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    final history = MaintenanceService.maintenances
        .where((item) {
          return item.description
                  .toLowerCase()
                  .contains(search.toLowerCase()) ||
              item.vehicleName
                  .toLowerCase()
                  .contains(search.toLowerCase());
        })
        .toList();

    history.sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des interventions'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Rechercher une intervention',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Text(
              '${history.length} intervention(s)',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: history.isEmpty
                  ? const Center(
                      child: Text('Aucune intervention trouvée'),
                    )
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final item = history[index];

                        return Card(
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              child: Icon(Icons.history),
                            ),
                            title: Text(item.description),
                            subtitle: Text(
                              '${item.vehicleName}\n'
                              '${item.date.day}/${item.date.month}/${item.date.year}',
                            ),
                            trailing: Text(
                              '${item.cost.toStringAsFixed(2)} \$',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}