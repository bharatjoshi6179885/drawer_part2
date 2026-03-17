import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DrawerHomePage extends StatelessWidget {
  const DrawerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green.shade100,
      child: Center(
        child: Text("Home"),
      ),
    );
  }
}
