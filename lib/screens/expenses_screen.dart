import 'package:flutter/material.dart';
import '../services/maintenance_service.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  Widget expenseCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Icon(icon, color: color, size: 40),
        title: Text(title),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final maintenances = MaintenanceService.maintenances;
    final total = MaintenanceService.totalCost;

    final double average = maintenances.isEmpty
        ? 0.0
        : total / maintenances.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dépenses automobiles'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Résumé financier',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          expenseCard(
            'Total des dépenses',
            '${total.toStringAsFixed(2)} \$',
            Icons.account_balance_wallet,
            Colors.blue,
          ),
          expenseCard(
            'Nombre d’entretiens',
            '${maintenances.length}',
            Icons.build,
            Colors.green,
          ),
          expenseCard(
            'Coût moyen par entretien',
            '${average.toStringAsFixed(2)} \$',
            Icons.bar_chart,
            Colors.orange,
          ),
          const SizedBox(height: 25),
          const Text(
            'Détails des dépenses',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          if (maintenances.isEmpty)
            const Center(
              child: Text('Aucune dépense enregistrée'),
            ),
          ...maintenances.map(
            (item) => Card(
              child: ListTile(
                leading: const Icon(
                  Icons.receipt_long,
                  color: Colors.blue,
                ),
                title: Text(item.description),
                subtitle: Text(item.vehicleName),
                trailing: Text(
                  '${item.cost.toStringAsFixed(2)} \$',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}