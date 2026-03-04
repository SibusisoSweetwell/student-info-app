// ===========================================
// VIEWMODEL - StudentViewModel
// A ViewModel holds the LOGIC and STATE for the View.
// It sits between the Model (data) and the View (UI).
// Think of it as the "brain" that the View talks to.
// ===========================================

import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentViewModel extends ChangeNotifier {
  // ========== DATA (from Model) ==========
  final Student _student = const Student(
    name: "Mpho",
    subjects: [
      "TPG316C", // Index 0
      "SOD316C", // Index 1
      "CMN316C", // Index 2
      "ITS316C", // Index 3
    ],
  );

  // ========== STATE ==========
  // Tracks which subject is currently selected
  int _subjectIndex = 0;

  // ========== GETTERS (what the View can read) ==========
  // Getter = a way for the View to READ data without changing it
  String get studentName => _student.name;

  String get favoriteSubject => _student.subjects[_subjectIndex];

  // ========== ACTIONS (what the View can trigger) ==========
  // Called when the "Change Subject" button is pressed
  void changeSubject() {
    // Move to next subject, wrap around at end using modulo (%)
    _subjectIndex = (_subjectIndex + 1) % _student.subjects.length;
    // notifyListeners = tells the View to rebuild (like setState)
    notifyListeners();
  }
}
