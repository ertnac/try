import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detection History'),
        backgroundColor: Colors.green[700],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildHistoryItem('Monstera Deliciosa', 'Spider Mites detected', '92%', '2 hours ago', Colors.red),
          _buildHistoryItem('Rose Bush', 'Aphids detected', '85%', 'Yesterday', Colors.orange),
          _buildHistoryItem('Tomato Plant', 'No pests detected', 'Healthy', '2 days ago', Colors.green),
          _buildHistoryItem('Lavender', 'Whiteflies detected', '78%', '3 days ago', Colors.orange),
          _buildHistoryItem('Snake Plant', 'No pests detected', 'Healthy', '4 days ago', Colors.green),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String plant, String issue, String status, String time, Color statusColor) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.green[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.eco, color: Colors.green),
        ),
        title: Text(plant, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(issue),
            SizedBox(height: 4),
            Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}