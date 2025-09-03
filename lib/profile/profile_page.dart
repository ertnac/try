import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile'),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.green[100],
              child: Icon(Icons.person, size: 50, color: Colors.green),
            ),
            SizedBox(height: 16),
            Text(
              'Gardener User',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'user@gardener.com',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 30),
            _buildProfileItem('My Garden', Icons.eco, () {}),
            _buildProfileItem('Scan History', Icons.history, () {}),
            _buildProfileItem('Saved Pests', Icons.bookmark, () {}),
            _buildProfileItem('Settings', Icons.settings, () {}),
            _buildProfileItem('Help & Support', Icons.help, () {}),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(String title, IconData icon, VoidCallback onTap) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}