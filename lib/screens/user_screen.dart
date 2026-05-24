import 'package:flutter/material.dart';
import 'package:pauseguitare/pages/user_page.dart';
import 'package:pauseguitare/widgets/shared/bottom_navbar.dart';
import 'package:pauseguitare/widgets/shared/floating_button.dart';
import 'package:pauseguitare/widgets/shared/navbar.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: Navbar(),
      body: UserPage(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingButton(),
      bottomNavigationBar: BottomNavbar(),
    );
  }
}
