import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../services/profile_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final profile = ProfileService.profile;

    nameController.text = profile.name;
    emailController.text = profile.email;
    phoneController.text = profile.phone;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void saveProfile() {
    if (_formKey.currentState!.validate()) {
      final profile = Profile(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
      );

      ProfileService.updateProfile(profile);

      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil enregistré avec succès'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                child: Icon(Icons.person, size: 65),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              ProfileService.profile.name.isEmpty
                  ? 'Utilisateur CarCare'
                  : ProfileService.profile.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nom complet',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Entrez votre nom'
                      : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Adresse courriel',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final email = value?.trim() ?? '';

                if (!RegExp(
                  r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                ).hasMatch(email)) {
                  return 'Courriel invalide';
                }

                return null;
              },
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Téléphone',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final phone = value?.trim() ?? '';

                if (!RegExp(
                  r'^\+?[0-9 ()-]{7,20}$',
                ).hasMatch(phone)) {
                  return 'Numéro de téléphone invalide';
                }

                if (phone.replaceAll(RegExp(r'\D'), '').length < 7) {
                  return 'Numéro de téléphone invalide';
                }

                return null;
              },
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: saveProfile,
              icon: const Icon(Icons.save),
              label: const Text('Enregistrer mon profil'),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const Center(
              child: Text('CarCare - Version 1.0'),
            ),
            const Center(
              child: Text('Projet final INF1083'),
            ),
          ],
        ),
      ),
    );
  }
}