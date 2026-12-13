import '../models/vehicle.dart';

class VehicleService {
  static final List<Vehicle> vehicles = [];

  static void addVehicle(Vehicle vehicle) {
    vehicles.add(vehicle);
  }

  static void deleteVehicle(int index) {
    vehicles.removeAt(index);
  }

  static void updateVehicle(int index, Vehicle vehicle) {
    vehicles[index] = vehicle;
  }
}