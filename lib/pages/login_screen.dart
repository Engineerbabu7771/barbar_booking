import 'package:barber_booking_app/common/glass_input_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff172ca2),
      body: Container(
        child: Stack(
          children: [
            //  ---- IMAGE ----
            Image.asset("assets/images/bg.png"),

            Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 2.5,
                right: 10.0,
                left: 10.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome\nBack",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Pacifico',
                      fontSize: 40.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30.0),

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

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  // LOGIN BUTTON!
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        "LOGIN",
                        style: TextStyle(fontWeight: FontWeight.w600,fontSize: 24),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
