import 'package:flutter/material.dart';

class Mystack extends StatefulWidget {
  const Mystack({super.key});

  @override
  State<Mystack> createState() => _MystackState();
}

class _MystackState extends State<Mystack> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(width: 400, height: 300, color: Colors.green),
        Container(width: 300, height: 200, color: Colors.blue),
        Container(width: 200, height: 100, color: Colors.yellow),
      ],
    );
  }
}
