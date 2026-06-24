import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("پنل مدیریت"),
        backgroundColor: Colors.red.shade800,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.admin_panel_settings, size: 80, color: Colors.red),
            SizedBox(height: 20),
            Text(
              "پنل مدیریت",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            _adminButton(
              Icons.shopping_bag,
              "مدیریت محصولات",
              () => Navigator.pushNamed(context, '/admin/products'),
            ),
            SizedBox(height: 20),
            _adminButton(
              Icons.people,
              "مدیریت کاربران",
              () => Navigator.pushNamed(context, '/admin/users'),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
              child: Text("بازگشت به فروشگاه"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _adminButton(IconData icon, String text, Function onTap) {
    return SizedBox(
      width: 250,
      child: ElevatedButton.icon(
        onPressed: () => onTap(),
        icon: Icon(icon),
        label: Text(text, style: TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 15),
          backgroundColor: Colors.blue.shade700,
        ),
      ),
    );
  }
}
