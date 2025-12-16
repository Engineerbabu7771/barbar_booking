import 'package:barber_booking_app/common/glass_input_field.dart';
import 'package:barber_booking_app/nav/bottom_nav.dart';
import 'package:barber_booking_app/pages/login_screen.dart';
import 'package:barber_booking_app/services/database.dart';
import 'package:barber_booking_app/services/shared_pref.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isLoading = false;

  void registration() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String username = nameController.text.trim();

    if (email != "" && password != "" && username != "") {
      try {
        setState(() {
          isLoading = true; // start loading
        });

        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        String id = randomAlphaNumeric(10);
        Map<String, dynamic> userInfoMap = {"Name": username, "Email": email};

        await DatabaseMethods().addUserInfo(userInfoMap, id);

        await SharedPrefHelpers.saveUserId(id);
        await SharedPrefHelpers.saveUserName(username);
        await SharedPrefHelpers.saveUserEmail(email);

        // Show SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.green,
            content: Text(
              "Registered Successfully",
              style: TextStyle(fontSize: 20.0),
            ),
          ),
        );

        // Navigate to next screen AFTER showing SnackBar
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const BottomNav()),
        );
      } on FirebaseAuthException catch (e) {
        // Show error SnackBar if registration fails
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              e.message ?? "Registration Failed",
              style: const TextStyle(fontSize: 18.0),
            ),
          ),
        );
      } finally {
        setState(() {
          isLoading = false; // stop loading
        });
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.orange,
          content: Text(
            "Please fill all fields",
            style: TextStyle(fontSize: 18.0),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 60.0, left: 10.0, right: 10.0),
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
            GlassInputField(
              icon: Icons.person,
              hint: "Username",
              controller: nameController,
            ),

            SizedBox(height: 20.0),

            // ----- EMAIL INPUT ----
            GlassInputField(
              icon: Icons.email,
              hint: "Email",
              controller: emailController,
            ),

            SizedBox(height: 20),

            // ---- PASSWORD INPUT -----
            GlassInputField(
              icon: Icons.lock,
              hint: "Password",
              obscureText: true,
              controller: passwordController,
            ),

            SizedBox(height: 20),

            // LOGIN BUTTON!
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 50,

              child: ElevatedButton(
                onPressed: () {
                  registration();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xfff85f3c),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "SIGN UP",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Already have an account? ",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                        text: "Log in",
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: Color(0xff172ca2),
    );
  }
}
