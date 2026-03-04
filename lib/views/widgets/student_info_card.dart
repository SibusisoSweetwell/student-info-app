// ===========================================
// WIDGET - StudentInfoCard (LO 5: Extracted Widget)
// A reusable widget that displays student information.
// Kept in views/widgets/ because it is a UI component.
// ===========================================

import 'package:flutter/material.dart';

class StudentInfoCard extends StatelessWidget {
  // Required parameters passed in from the View
  final String studentName;
  final String favoriteSubject;

  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.favoriteSubject,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding = Space INSIDE the container
      padding: const EdgeInsets.all(20),
      // decoration = Visual styling
      decoration: BoxDecoration(
        // color = Background color
        color: Colors.white,
        // borderRadius = Rounded corners
        borderRadius: BorderRadius.circular(15),
        // border = Outline around the container
        border: Border.all(
          color: Colors.blue,
          width: 2, // 2 pixels thick
        ),
      ),
      child: Column(
        children: [
          // Student Name Text
          Text(
            "Student Name: $studentName",
            style: const TextStyle(fontSize: 24),
          ),
          // SizedBox = Empty space for spacing
          const SizedBox(height: 10),
          // Favorite Subject Text
          Text(
            "Favorite Subject: $favoriteSubject",
            style: const TextStyle(fontSize: 20, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
