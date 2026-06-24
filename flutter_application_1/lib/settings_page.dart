import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تنظیمات")),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("ویرایش پروفایل"),
            onTap: () => Navigator.pushNamed(context, '/editProfile'),
          ),
          ListTile(
            leading: Icon(Icons.wallet),
            title: Text("کیف پول"),
            onTap: () => Navigator.pushNamed(context, '/wallet'),
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("اعلان‌ها"),
            trailing: Switch(value: true, onChanged: (value) {}),
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text("زبان"),
            subtitle: Text("فارسی"),
          ),
        ],
      ),
    );
  }
}
