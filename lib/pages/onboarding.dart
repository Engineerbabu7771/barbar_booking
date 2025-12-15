import 'package:flutter/material.dart';

class OnboardinPage extends StatefulWidget {
  const OnboardinPage({super.key});

  @override
  State<OnboardinPage> createState() => _OnboardinPageState();
}

class _OnboardinPageState extends State<OnboardinPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(children: [Image.asset("assets/images/barber.png")]),
      ),
    );
  }
}
