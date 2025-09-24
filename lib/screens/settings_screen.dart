import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final Color mainBlue = const Color(0xFF2563C8);

  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: mainBlue,
        title: Text("Settings"),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSectionTitle("General"),
          _buildTile(Icons.language, "App Language", "English"),
          _buildTile(Icons.translate, "Translation Languages", "English ↔ Hindi"),
          _buildTile(Icons.dark_mode, "Theme", "Light / Dark"),
          SizedBox(height: 20),
          _buildSectionTitle("Accessibility"),
          _buildTile(Icons.text_fields, "Text Size", "Medium"),
          _buildTile(Icons.color_lens, "High Contrast Mode", "Off"),
          _buildTile(Icons.hearing, "Voice Speed", "Normal"),
          SizedBox(height: 20),
          _buildSectionTitle("Notifications"),
          _buildTile(Icons.notifications, "Translation Alerts", "Enabled"),
          _buildTile(Icons.alarm, "Daily Practice Reminder", "8:00 PM"),
          SizedBox(height: 20),
          _buildSectionTitle("Account"),
          _buildTile(Icons.person, "Profile Settings", "Update Info"),
          _buildTile(Icons.logout, "Logout", "Sign out"),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Color(0xFF133064),
        ),
      ),
    );
  }

  Widget _buildTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: mainBlue.withOpacity(0.15),
          child: Icon(icon, color: mainBlue),
        ),
        title: Text(title,
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
        subtitle: Text(subtitle, style: TextStyle(color: Colors.black54)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
        onTap: () {
          // TODO: Navigate to detail settings page
        },
      ),
    );
  }
}