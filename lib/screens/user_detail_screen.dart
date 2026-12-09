import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;
  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Avatar & Nama
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.deepPurple,
                child: Text(
                  user.initial,
                  style: const TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                user.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Center(
              child: Text(
                '@${user.username}',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const Divider(height: 32),

            // Informasi Kontak
            const Text(
              'Informasi Kontak',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildInfoTile(Icons.email, 'Email', user.email),
            _buildInfoTile(Icons.phone, 'Telepon', user.phone),
            _buildInfoTile(Icons.language, 'Website', user.website),
            const Divider(height: 32),

            // Informasi Alamat & Geo
            const Text(
              'Alamat & Koordinat Geo',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildInfoTile(Icons.location_on, 'Jalan', user.address.street),
            _buildInfoTile(Icons.apartment, 'Suite', user.address.suite),
            _buildInfoTile(Icons.location_city, 'Kota', user.address.city),
            _buildInfoTile(Icons.markunread_mailbox, 'Kode Pos', user.address.zipcode),
            _buildInfoTile(
              Icons.public,
              'Koordinat (Lat, Lng)',
              '${user.address.geo.lat}, ${user.address.geo.lng}',
            ),
            const Divider(height: 32),

            // Informasi Perusahaan
            const Text(
              'Perusahaan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildInfoTile(Icons.business, 'Nama Perusahaan', user.company.name),
            _buildInfoTile(Icons.format_quote, 'Slogan (CatchPhrase)', user.company.catchPhrase),
            _buildInfoTile(Icons.work, 'Bidang Bisnis (BS)', user.company.bs),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}