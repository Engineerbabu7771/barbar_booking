import 'package:barber_booking_app/pages/booking_screen.dart';
import 'package:barber_booking_app/pages/home.dart';
import 'package:barber_booking_app/pages/profile_screen.dart';
import 'package:flutter/material.dart';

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
    // Initialize your pages here
    homepage = const HomeScreen();
    booking = const BookingScreen();
    profile = const ProfileScreen();

    pages = [homepage, booking, profile];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
