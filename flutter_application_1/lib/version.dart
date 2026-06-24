import 'package:flutter/material.dart';

class Version extends StatefulWidget {
  const Version({super.key});

  @override
  State<Version> createState() => _YtttttState();
}

class _YtttttState extends State<Version> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        // Max Size
        Container(width: 400, height: 300, color: Colors.green),
        Container(width: 300, height: 200, color: Colors.blue),
        Container(width: 200, height: 100, color: Colors.yellow),
      ],
    );
  }
}
