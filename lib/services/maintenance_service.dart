import '../models/maintenance.dart';

class MaintenanceService {
  static final List<Maintenance> maintenances = [];

  static void addMaintenance(Maintenance maintenance) {
    maintenances.add(maintenance);
  }

  static void deleteMaintenance(int index) {
    maintenances.removeAt(index);
  }

  static double get totalCost {
    return maintenances.fold<double>(
      0.0,
      (total, item) => total + item.cost,
    );
  }
}