import 'package:flutter/material.dart';

class Registerscreen extends StatelessWidget {
  Registerscreen({super.key});
  late bool isworker;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isworker?'Worker Register':'User Register'),
      ),
      body: Text('Login Screen for ${isworker ? "Worker" : "Client"}'),
    );
  }
}
