import 'package:flutter/material.dart';
import 'vehicles_screen.dart';
import 'maintenance_screen.dart';
import 'expenses_screen.dart';
import 'history_screen.dart';
import 'vehicle_status_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget menuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Widget screen,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.blue,
          size: 35,
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => screen,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CarCare'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              'Bienvenue sur CarCare',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text('Votre tableau de bord automobile'),
            const SizedBox(height: 25),
            menuCard(
              context,
              'Mes véhicules',
              'Gérer mes véhicules',
              Icons.directions_car,
              const VehiclesScreen(),
            ),
            menuCard(
              context,
              'État du véhicule',
              'Suivre les composants du véhicule',
              Icons.monitor_heart,
              const VehicleStatusScreen(),
            ),
            menuCard(
              context,
              'Entretien',
              'Gérer les entretiens automobiles',
              Icons.build,
              const MaintenanceScreen(),
            ),
            menuCard(
              context,
              'Dépenses',
              'Consulter les dépenses automobiles',
              Icons.account_balance_wallet,
              const ExpensesScreen(),
            ),
            menuCard(
              context,
              'Historique',
              'Consulter les anciennes interventions',
              Icons.history,
              const HistoryScreen(),
            ),
            menuCard(
              context,
              'Mon profil',
              'Gérer mes informations personnelles',
              Icons.person,
              const ProfileScreen(),
            ),
          ],
        ),
      ),
    );
  }
}