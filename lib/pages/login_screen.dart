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
                left: 20.0,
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

                  // ----- EMAIL INPUT ----
                  Container(
                    height: 55,
                    decoration: BoxDecoration(
                      color: Color(0xff4c5aa5),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.email),
                          hint: Text("Email"),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 30.0),

                  // ---- PASSWORD INPUT -----
                  Container(
                    height: 55,

                    decoration: BoxDecoration(
                      color: Color(0xff4c5aa5),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.password),
                          hint: Text("Password"),
                        ),
                      ),
                    ),
                  ),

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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
