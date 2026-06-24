import 'package:flutter/material.dart';

class Panel extends StatefulWidget {
  const Panel({super.key});

  @override
  State<Panel> createState() => _PanelState();
}

class _PanelState extends State<Panel> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          bottom: const TabBar(
            tabs: [
              Tab(text: "add product"),
              Tab(/*icon: Icon(Icons.camera_alt),*/ text: "del product"),
              Tab(text: "edit product"),
            ],
          ),
        ),
        body: const TabBarView(children: [FirstScreen(), SecondScreen()]),
      ),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        '1.syhujwsj',
        style: TextStyle(fontSize: 50),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        '1.jewlary'
        'ehehe',
        style: TextStyle(fontSize: 50),
        textAlign: TextAlign.center,
      ),
    );
  }
}
