import 'package:barber_booking_app/services/widget_support.dart';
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
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(color: Color(0xff2c3925)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- IMAGE
            Image.asset("assets/images/barber.png"),

            // --- SPACE
            const SizedBox(height: 20),

            // ---HEADLINE!
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Fresh Cuts, Sharp Style",
                style: AppWidget.headlineTextStyle(26.0),
              ),
            ),

            // --- SPACE
            const SizedBox(height: 10),

            // --- DESCRIPTION
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Book your haircut, beard trim, or grooming session with "
                "professional barbers. Choose your style, pick a time, and "
                "look your best — effortlessly.",
                style: TextStyle(
                  color: Color.fromARGB(180, 255, 255, 255),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
            ),

            // --- BUTTON
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 42.0,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    "BOOK NOW",
                    style: TextStyle(
                      color: Color(0xff2c3925),
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
