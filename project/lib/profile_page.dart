

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueGrey,       // Updated
        foregroundColor: Colors.white,
        title: const Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blueGrey[200],   // Updated
            ),
            const SizedBox(height: 15),
            Text(
              "User Information",
              style: GoogleFonts.roboto(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],           // Updated
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Basic details and account overview.",
              style: GoogleFonts.roboto(
                color: Colors.blueGrey[600],           // Updated
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey[200], // Updated
                foregroundColor: Colors.black,
                fixedSize: const Size(150, 45),
              ),
              child: const Text("Update Info"),
            )
          ],
        ),
      ),
    );
  }
}
