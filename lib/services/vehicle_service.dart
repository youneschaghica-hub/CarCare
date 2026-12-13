import '../models/vehicle.dart';

class VehicleService {
  static final List<Vehicle> vehicles = [];

  static void addVehicle(Vehicle vehicle) {
    vehicles.add(vehicle);
  }
}