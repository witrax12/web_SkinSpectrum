import 'package:flutter/material.dart';
import '../components/navbar.dart';
import '../components/footer.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 120),
                // Ya no existe ContactSection → se elimina
                Footer(),
              ],
            ),
          ),

          NavBar(),
        ],
      ),
    );
  }
}
