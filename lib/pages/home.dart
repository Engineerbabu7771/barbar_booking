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
      backgroundColor: const Color(0xff2c3925),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Text Section with Padding
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "GOOD MORNING",
                  style: TextStyle(
                    color: Color(0xfffdece7),
                    fontSize: 22.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const Text(
                  "ALBERT",
                  style: TextStyle(
                    color: Color(0xfffdece7),
                    fontSize: 40.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 120.0),
                  child: const Divider(
                    color: Color(0xfffdece7),
                    thickness: 4.0,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Ready for a fresh look today?",
                  style: TextStyle(
                    color: Color(0xfffdece7),
                    fontSize: 18.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const Text(
                  "Book your next haircut or beard trim",
                  style: TextStyle(
                    color: Color.fromARGB(180, 253, 236, 231),
                    fontSize: 15.0,
                  ),
                ),

                const Text(
                  "with trusted professional barbers near you.",
                  style: TextStyle(
                    color: Color.fromARGB(180, 253, 236, 231),
                    fontSize: 15.0,
                  ),
                ),
              ],
            ),
          ),


          // 🔹 Container WITHOUT padding
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(color: Color(0xfffdece7)),
              child: const Column(children: [
                Divider(color: Color(0xff2c3925),thickness: 8.0,)
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
