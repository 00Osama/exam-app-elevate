import 'package:flutter/material.dart';

// Shown when the route name is not found
class DefaultView extends StatelessWidget {
  const DefaultView({super.key});

  @override
  Widget build(BuildContext context) {
return const Scaffold(body: Center(child: Text('DEFAULT')));  }
}