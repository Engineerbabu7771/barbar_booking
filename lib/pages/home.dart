import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light),
    );

    return Scaffold(
      backgroundColor: Color(0xff2c3925),
      body: Container(
        margin: EdgeInsets.only(top: 50.0, left: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "GOOD MORNING",
              style: TextStyle(
                color: Color(0xfffdece7),
                fontSize: 22.0,
                fontWeight: FontWeight.w500,
              ),
            ),

            Text(
              "ALBERT",
              style: TextStyle(
                color: Color(0xfffdece7),
                fontSize: 40.0,
                fontWeight: FontWeight.bold,
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 120.0),
              child: Divider(color: Color(0xfffdece7), thickness: 4.0),
            ),

            const SizedBox(height: 5),

            Text(
              "Ready for a fresh look today?",
              style: TextStyle(
                color: Color(0xfffdece7),
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
              ),
            ),


            Text(
              "Book your next haircut or beard trim",
              style: TextStyle(
                color: Color.fromARGB(180, 253, 236, 231),
                fontSize: 15.0,
              ),
            ),


            Text(
              "with trusted professional barbers near you.",
              style: TextStyle(
                color: Color.fromARGB(180, 253, 236, 231),
                fontSize: 15.0,
              ),
            ),

            
          ],
        ),
      ),
    );
  }
}
