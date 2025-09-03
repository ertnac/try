import 'package:flutter/material.dart';

class AnalysisPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis'),
        backgroundColor: Colors.green[700],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildNotificationItem(
            'New Pest Alert',
            'Aphids detected in your area',
            Icons.warning,
            Colors.orange,
            '2 hours ago',
          ),
          _buildNotificationItem(
            'Treatment Reminder',
            'Time to apply neem oil treatment',
            Icons.notifications_active,
            Colors.green,
            'Yesterday',
          ),
          _buildNotificationItem(
            'Scan Results Ready',
            'Your pest scan has been analyzed',
            Icons.assignment_turned_in,
            Colors.blue,
            '2 days ago',
          ),
          _buildNotificationItem(
            'Seasonal Alert',
            'Spider mite season is approaching',
            Icons.warning_amber,
            Colors.red,
            '1 week ago',
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(String title, String message, IconData icon, Color color, String time) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(message),
        trailing: Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
      ),
    );
  }
}