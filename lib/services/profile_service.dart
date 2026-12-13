import '../models/profile.dart';

class ProfileService {
  static Profile profile = Profile(
    name: '',
    email: '',
    phone: '',
  );

  static void updateProfile(Profile newProfile) {
    profile = newProfile;
  }
}