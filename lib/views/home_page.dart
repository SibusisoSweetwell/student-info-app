// ===========================================
// VIEW - HomePage
// The View is the UI. It shows data from the ViewModel
// and sends user actions back to the ViewModel.
// Think of it as the "face" of the app.
// ===========================================

import 'package:flutter/material.dart';
import '../viewmodels/student_viewmodel.dart';
import 'widgets/student_info_card.dart';

// LO 3 & 4: StatefulWidget - because the UI changes over time
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ========== VIEWMODEL ==========
  // The View creates and talks to the ViewModel
  final StudentViewModel _viewModel = StudentViewModel();

  @override
  Widget build(BuildContext context) {
    // Scaffold = Basic app structure (LO 3)
    return Scaffold(
      // ========== APP BAR ==========
      appBar: AppBar(
        // title = Text shown in the app bar
        title: const Text("My Student Card"),
        // Styling handled by global theme (LO 8)
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              print("Settings pressed");
            },
          ),
        ],
      ),

      // ========== BODY (MAIN CONTENT) ==========
      // LO 7: Responsive layout with scroll + padding + full-width button
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // LO 5: Extracted widget - reads data FROM the ViewModel
                StudentInfoCard(
                  studentName: _viewModel.studentName,
                  favoriteSubject: _viewModel.favoriteSubject,
                ),

                const SizedBox(height: 30),

                // LO 6: Button calls ViewModel action, then setState refreshes UI
                SizedBox(
                  width: double.infinity, // Full-width button (LO 7)
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        // Tell ViewModel to change the subject
                        _viewModel.changeSubject();
                      });
                    },
                    child: const Text("Change Subject"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // ========== FLOATING ACTION BUTTON ==========
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("FAB pressed");
        },
        child: const Icon(Icons.add),
      ),

      // ========== BOTTOM NAVIGATION ==========
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
