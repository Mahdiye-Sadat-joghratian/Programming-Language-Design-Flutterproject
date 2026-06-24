import 'package:flutter/material.dart';

class ManageUsersPage extends StatefulWidget {
  @override
  State<ManageUsersPage> createState() => _ManageUsersPageState();
}

class _ManageUsersPageState extends State<ManageUsersPage> {
  List<Map<String, dynamic>> users = [
    {"id": 1, "name": "علی رضایی", "email": "ali25@gmail.com", "role": "کاربر"},
    {
      "id": 2,
      "name": "مریم محمدی",
      "email": "maryam@gmail.com",
      "role": "کاربر",
    },
    {"id": 3, "name": "رضا کریمی", "email": "reza@gmail.com", "role": "ادمین"},
    {"id": 4, "name": "سارا نظری", "email": "sara@gmail.com", "role": "کاربر"},
  ];

  void _addUser() {
    TextEditingController nameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    String selectedRole = "کاربر";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("افزودن کاربر جدید"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "نام"),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "ایمیل"),
            ),
            DropdownButtonFormField(
              value: selectedRole,
              items: ["کاربر", "ادمین"].map((role) {
                return DropdownMenuItem(value: role, child: Text(role));
              }).toList(),
              onChanged: (value) => selectedRole = value.toString(),
              decoration: InputDecoration(labelText: "نقش"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("لغو"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                users.add({
                  "id": users.length + 1,
                  "name": nameController.text,
                  "email": emailController.text,
                  "role": selectedRole,
                });
              });
              Navigator.pop(context);
            },
            child: Text("ذخیره"),
          ),
        ],
      ),
    );
  }

  void _editUser(int index) {
    TextEditingController nameController = TextEditingController(
      text: users[index]["name"],
    );
    TextEditingController emailController = TextEditingController(
      text: users[index]["email"],
    );
    String selectedRole = users[index]["role"];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("ویرایش کاربر"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "نام"),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "ایمیل"),
            ),
            DropdownButtonFormField(
              value: selectedRole,
              items: ["کاربر", "ادمین"].map((role) {
                return DropdownMenuItem(value: role, child: Text(role));
              }).toList(),
              onChanged: (value) => selectedRole = value.toString(),
              decoration: InputDecoration(labelText: "نقش"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("لغو"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                users[index] = {
                  "id": users[index]["id"],
                  "name": nameController.text,
                  "email": emailController.text,
                  "role": selectedRole,
                };
              });
              Navigator.pop(context);
            },
            child: Text("ذخیره"),
          ),
        ],
      ),
    );
  }

  void _deleteUser(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("حذف کاربر"),
        content: Text("آیا از حذف '${users[index]["name"]}' مطمئن هستید؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("خیر"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                users.removeAt(index);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text("بله، حذف کن"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("مدیریت کاربران"),
        backgroundColor: Colors.red.shade700,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: _addUser,
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: CircleAvatar(child: Text(users[index]["name"][0])),
              title: Text(users[index]["name"]),
              subtitle: Text(users[index]["email"]),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Chip(
                    label: Text(users[index]["role"]),
                    backgroundColor: users[index]["role"] == "ادمین"
                        ? Colors.red.shade100
                        : Colors.green.shade100,
                  ),
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _editUser(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteUser(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
