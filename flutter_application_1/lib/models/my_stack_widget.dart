import 'package:flutter/material.dart';


class MyStackWidget extends StatefulWidget {
  const MyStackWidget({super.key});

  @override
  State<MyStackWidget> createState() => _MyStackWidgetState();
}

class _MyStackWidgetState extends State<MyStackWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: <Widget>[
        Container(
          height: 300,
          width: 400,
          color: Colors.green,
          child: const Center(
            child: Text(
              'Top Widget: Green',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
        Positioned(
          top: 30,
          right: 20,
          child: Container(
            height: 100,
            width: 150,
            color: Colors.blue,
            child: const Center(
              child: Text(
                'Middle Widget',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ),
        Positioned(
          top: 30,
          left: 20,
          child: Container(
            height: 100,
            width: 150, // width رو اصلاح کردم تا دیده بشه
            color: Colors.orange,
            child: const Center(
              child: Text(
                'Bottom Widget',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
