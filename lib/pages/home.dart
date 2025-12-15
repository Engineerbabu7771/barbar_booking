import 'package:barber_booking_app/services/widget_support.dart';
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
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: Color(0xff2c3925), thickness: 8.0),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Text(
                        "SERVICES",
                        style: AppWidget.greenTextStyle(26.0),
                      ),
                    ),
                    SizedBox(height: 20.0),

                    // SERVICE!
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Color(0xfffdece7),
                              border: Border.all(
                                color: Color(0xff2c3925),
                                width: 7,
                              ),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Color(0xff2c3925),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/scissors.png",
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(width: 20.0),

                          // Wrap the text in Expanded
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "HAIR CUT",
                                  style: AppWidget.greenTextStyle(24.0),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Classic & modern styles tailored to you",
                                  style: TextStyle(
                                    color: Color(0xff2c3925).withOpacity(0.5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: Divider(color: Color(0xff2c3925), thickness: 4.0),
                    ),

                    // SERVICE!
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Color(0xfffdece7),
                              border: Border.all(
                                color: Color(0xff2c3925),
                                width: 7,
                              ),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Color(0xff2c3925),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/razor.png",
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(width: 20.0),

                          // Wrap the text in Expanded
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "SHAVING",
                                  style: AppWidget.greenTextStyle(24.0),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Classic & modern styles tailored to you",
                                  style: TextStyle(
                                    color: Color(0xff2c3925).withOpacity(0.5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: Divider(color: Color(0xff2c3925), thickness: 4.0),
                    ),

                    // SERVICE!
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Color(0xfffdece7),
                              border: Border.all(
                                color: Color(0xff2c3925),
                                width: 7,
                              ),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Color(0xff2c3925),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/lotion.png",
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(width: 20.0),

                          // Wrap the text in Expanded
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "LOTION",
                                  style: AppWidget.greenTextStyle(24.0),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Classic & modern styles tailored to you",
                                  style: TextStyle(
                                    color: Color(0xff2c3925).withOpacity(0.5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: Divider(color: Color(0xff2c3925), thickness: 4.0),
                    ),

                    // SERVICE!
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Color(0xfffdece7),
                              border: Border.all(
                                color: Color(0xff2c3925),
                                width: 7,
                              ),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Color(0xff2c3925),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/hair-color.png",
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(width: 20.0),

                          // Wrap the text in Expanded
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "HAIR COLORING",
                                  style: AppWidget.greenTextStyle(24.0),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Classic & modern styles tailored to you",
                                  style: TextStyle(
                                    color: Color(0xff2c3925).withOpacity(0.5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: Divider(color: Color(0xff2c3925), thickness: 4.0),
                    ),

                    SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
