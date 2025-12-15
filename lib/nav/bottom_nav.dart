import 'package:barber_booking_app/pages/booking_screen.dart';
import 'package:barber_booking_app/pages/home.dart';
import 'package:barber_booking_app/pages/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int currentTabIndex = 0;

  late List<Widget> pages;
  late Widget currentPage;
  late HomeScreen homepage;
  late BookingScreen booking;
  late ProfileScreen profile;

  @override
  void initState() {
    homepage = const HomeScreen();
    booking = const BookingScreen();
    profile = const ProfileScreen();

    pages = [homepage, booking, profile];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The body switches based on the index
      body: pages[currentTabIndex],

      // THE CURVED NAVIGATION BAR
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
        backgroundColor: const Color(
          0xfffdece7,
        ), // Matches your Home Screen bottom container
        color: const Color(0xff2c3925), // The color of the bar itself
        animationDuration: const Duration(milliseconds: 500),
        onTap: (int index) {
          setState(() {
            currentTabIndex = index;
          });
        },
        items: const [
          Icon(Icons.home_filled, color: Colors.white, size: 30),
          Icon(Icons.book, color: Colors.white, size: 30),
          Icon(Icons.person, color: Colors.white, size: 30),
        ],
      ),
    );
  }
}
