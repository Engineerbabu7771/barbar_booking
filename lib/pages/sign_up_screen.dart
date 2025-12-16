import 'package:barber_booking_app/common/glass_input_field.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 60.0, left: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello...",
              style: TextStyle(
                fontFamily: "Pacifico",
                color: Colors.white,
                fontSize: 39.0,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 80.0),

            // ----- USERNAME INPUT ----
            GlassInputField(icon: Icons.person, hint: "Username"),

            SizedBox(height: 20.0),

            // ----- EMAIL INPUT ----
            GlassInputField(icon: Icons.email, hint: "Email"),

            SizedBox(height: 20),

            // ---- PASSWORD INPUT -----
            GlassInputField(
              icon: Icons.lock,
              hint: "Password",
              obscureText: true,
            ),

            SizedBox(height: 20),

            // ---- CONFIRM PASSWORD INPUT -----
            GlassInputField(
              icon: Icons.lock,
              hint: "Confirm Password",
              obscureText: true,
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
      backgroundColor: Color(0xff172ca2),
    );
  }
}
