# Student Info Card App

**TPG316C Unit One Tutorial** — Building a "Student Info Card"  
A complete Flutter guide covering **LO1 – LO9**.

---

## Unit One Learning Objectives

| LO | Description |
|----|-------------|
| LO 1 | Set Up a New Flutter Project |
| LO 2 | Implement Material Widgets |
| LO 3 | Use a Scaffold for Basic Layout |
| LO 4 | Stateful vs Stateless Widgets |
| LO 5 | Extract Widgets for Clean Code |
| LO 6 | Manage State with `setState()` |
| LO 7 | Build Responsive Layouts |
| LO 8 | Apply Themes |
| LO 9 | Push to GitHub & Pull Updates |

---

## App Progression Screenshots

### Figure 1 — Material vs Cupertino Design
![Material vs Cupertino](assets/images/fig1_material_vs_cupertino.png)

> LO 2: Material Design (Google) uses blue buttons, shadows, and rounded corners. Cupertino (Apple) uses white/grey, flat design, and sharp edges.

---

### Figure 2 — LO 2: No Scaffold (Placeholder)
![No Scaffold](assets/images/fig2_placeholder_no_scaffold.png)

> Without a `Scaffold`, the app shows a grey crosshatch `Placeholder()` widget — just a temporary screen.

---

### Figure 3 — LO 3: Scaffold Applied
![Scaffold Applied](assets/images/fig3_lo3_scaffold.png)

> After adding `Scaffold` with an `AppBar`, `body`, `FloatingActionButton`, and `BottomNavigationBar`, the app has a proper screen structure.

---

### Figure 4 — LO 4: Stateful Widget
![Stateful Widget](assets/images/fig4_lo4_stateful_widget.png)

> Converting `MyHomePage` to a `StatefulWidget` allows state variables (`studentName`, `favoriteSubject`) to be stored and shown on screen.

---

### Figure 5 — LO 5: Widget to Extract
![Widget to Extract](assets/images/fig5_lo5_widget_to_extract.png)

> The `StudentInfoCard` (highlighted in red) is the code to extract into its own `StatelessWidget` for clean, reusable code.

---

### Figure 6 — LO 6: setState() in Action
![setState in Action](assets/images/fig6_lo6_change_subject.png)

> Pressing the **Change Subject** button calls `setState()`, cycling through subjects using the modulo operator: `subjectIndex = (subjectIndex + 1) % subjects.length`.

---

### Figure 7 — LO 8: Global Theme Applied
![Global Theme](assets/images/fig7_lo8_global_theme.png)

> Setting `primarySwatch: Colors.orange` in `ThemeData` applies an orange colour globally to the `AppBar`, `ElevatedButton`, and `FloatingActionButton`.

---

## Project Structure

```
student_info_app/
├── lib/
│   └── main.dart          ← All app code lives here
├── assets/
│   └── images/            ← Tutorial screenshots
├── pubspec.yaml
└── README.md
```

## Running the App

```bash
flutter run -d windows   # Windows desktop
flutter run -d chrome    # Web browser
flutter run              # Connected Android/iOS device
```

## Requirements

- Flutter SDK
- VS Code with Flutter extension
- Git + GitHub account

---

*TPG316C — Unit 1 | Student Info Card App*
