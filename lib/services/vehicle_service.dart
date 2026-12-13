import '../models/vehicle.dart';

class VehicleService {
  static final List<Vehicle> vehicles = [];

  static final Map<Vehicle, Map<String, String>> statuses = {};

  static void addVehicle(Vehicle vehicle) {
    vehicles.add(vehicle);
  }

  static void deleteVehicle(int index) {
    statuses.remove(vehicles[index]);
    vehicles.removeAt(index);
  }

  static void updateVehicle(int index, Vehicle vehicle) {
    final oldVehicle = vehicles[index];
    final oldStatus = statuses.remove(oldVehicle);

    vehicles[index] = vehicle;

    if (oldStatus != null) {
      statuses[vehicle] = oldStatus;
    }
  }

  static String getStatus(Vehicle vehicle, String component) {
    return statuses[vehicle]?[component] ?? 'Non vérifié';
  }

  static void setStatus(
    Vehicle vehicle,
    String component,
    String status,
  ) {
    statuses.putIfAbsent(vehicle, () => {});
    statuses[vehicle]![component] = status;
  }
}