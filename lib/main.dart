// ===========================================
// IMPORT: Bring in Flutter's Material Design widgets
// Like borrowing tools from a friend
// ===========================================
import 'package:flutter/material.dart';

// ===========================================
// MAIN FUNCTION - Where the app starts
// Like the power button on your TV
// ===========================================
void main() {
  // runApp = Flutter command to start the app
  // MyApp() = Create our main widget
  // const = This widget never changes
  runApp(const MyApp());
}

// ===========================================
// MYAPP WIDGET - The root of our app
// StatelessWidget = This widget never changes (like your ID photo)
// ===========================================
class MyApp extends StatelessWidget {
  // Constructor - creates the widget
  const MyApp({super.key});

  // build = This method creates the user interface
  @override
  Widget build(BuildContext context) {
    // MaterialApp = Google-style wrapper for our entire app
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title = Name shown when switching between apps
      title: 'Student Info App',
      // LO 8: theme = Global visual styling for the whole app
      theme: ThemeData(
        // primarySwatch = Main color scheme (like school uniform)
        // Changed to orange to apply global theme (LO 8)
        primarySwatch: Colors.orange,
        // Apply orange theme to all ElevatedButtons globally
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
        ),
        // Apply orange to FloatingActionButton globally
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
      ),
      // home = First screen users see when app opens
      home: const MyHomePage(),
    );
  }
}

// ===========================================
// MYHOMEPAGE WIDGET - The main screen
// LO 4: StatefulWidget = This widget CAN change (like your mood)
// ===========================================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // ========== STATE VARIABLES ==========
  // These variables hold the current state of the app
  final String studentName = 'Mpho';

  // List of subjects to cycle through (not final - new subjects can be added)
  List<String> subjects = ['TPG316C', 'SOD316C', 'CMN316C', 'ITS316C'];

  // Index to track which subject is currently displayed
  int subjectIndex = 0;

  // Current favorite subject shown on the card
  String favoriteSubject = 'TPG316C';

  // ========== BOTTOM NAV STATE ==========
  // 0 = Home, 1 = Profile
  int _currentNavIndex = 0;

  // ========== SETTINGS DIALOG ==========
  void _openSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('App: Student Info Card'),
            SizedBox(height: 8),
            Text('Version: 1.0.0'),
            SizedBox(height: 8),
            Text('Module: TPG316C'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // ========== ADD SUBJECT DIALOG ==========
  void _addSubject() {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Subject'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'e.g. MAT316C',
            labelText: 'Subject Code',
            border: OutlineInputBorder(),
          ),
          textCapitalization: TextCapitalization.characters,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newSubject = controller.text.trim();
              if (newSubject.isNotEmpty) {
                setState(() {
                  subjects.add(newSubject);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Subject "$newSubject" added!'),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // LO 3: Scaffold = Basic app structure (skeleton of the screen)
    return Scaffold(
      // ========== APP BAR ==========
      appBar: AppBar(
        // title = Text shown in the top bar
        title: const Text('My Student Card'),
        actions: [
          // Settings icon button in the top right
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _openSettings, // Opens settings dialog
          ),
        ],
      ),
      // ========== BODY - switches between Home and Profile ==========
      body: _currentNavIndex == 0 ? _buildHome() : _buildProfile(),
      // ========== FLOATING ACTION BUTTON ==========
      floatingActionButton: FloatingActionButton(
        onPressed: _addSubject, // Opens add subject dialog
        tooltip: 'Add Subject',
        child: const Icon(Icons.add),
      ),
      // ========== BOTTOM NAVIGATION BAR ==========
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          // setState = update which tab is selected
          setState(() {
            _currentNavIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  // ========== HOME SCREEN CONTENT ==========
  Widget _buildHome() {
    return Center(
      // LO 7: SingleChildScrollView = Makes content scrollable if it overflows
      child: SingleChildScrollView(
        // LO 7: Padding = Space around the content (like a margin)
        child: Padding(
          padding: const EdgeInsets.all(20.0), // 20 pixels on all sides
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ===========================================
              // LO 5: EXTRACTED WIDGET - StudentInfoCard
              // ===========================================
              StudentInfoCard(
                studentName: studentName,
                favoriteSubject: favoriteSubject,
              ),
              // ===========================================
              // END OF EXTRACTED WIDGET
              // ===========================================
              const SizedBox(height: 30),
              // ========== LO 6: CHANGE SUBJECT BUTTON ==========
              ElevatedButton(
                onPressed: () {
                  // setState = Tell Flutter "Something changed! Redraw!"
                  setState(() {
                    // Move to next subject, wrap around at end
                    // % = modulo operator (remainder after division)
                    subjectIndex = (subjectIndex + 1) % subjects.length;
                    // Update favoriteSubject with new subject from list
                    favoriteSubject = subjects[subjectIndex];
                  });
                },
                child: const Text("Change Subject"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ========== PROFILE SCREEN CONTENT ==========
  Widget _buildProfile() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Profile avatar
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.orange,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 20),
            // Student name
            Text(
              studentName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Current subject
            Text(
              'Current Subject: $favoriteSubject',
              style: const TextStyle(fontSize: 16, color: Colors.orange),
            ),
            const SizedBox(height: 20),
            // All subjects list
            const Text(
              'All Subjects:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...subjects.map(
              (s) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      s == favoriteSubject
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Text(s, style: const TextStyle(fontSize: 15)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===========================================
// LO 5: EXTRACT WIDGETS FOR CLEAN CODE
// StudentInfoCard = Separate widget for the student info display
// StatelessWidget = This card just displays data, it doesn't change
// ===========================================
class StudentInfoCard extends StatelessWidget {
  // Parameters this widget needs (passed in from parent)
  final String studentName;
  final String favoriteSubject;

  // Constructor - requires studentName and favoriteSubject
  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.favoriteSubject,
  });

  @override
  Widget build(BuildContext context) {
    // Container = A box that can be styled (like a picture frame)
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        // Border around the card
        border: Border.all(color: Colors.blue, width: 1.5),
        // Rounded corners
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        children: [
          // Display student name
          Text(
            'Student Name: $studentName',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 8),
          // Display current favorite subject
          Text(
            'Favorite Subject: $favoriteSubject',
            style: const TextStyle(fontSize: 16, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}
