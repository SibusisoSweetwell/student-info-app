// ===========================================
// MODEL - Student
// A model holds the DATA / structure of a thing.
// Think of it as the "blueprint" of what a Student looks like.
// ===========================================

class Student {
  // Properties = the data a Student has
  final String name;
  final List<String> subjects;

  // Constructor - creates a Student object
  const Student({
    required this.name,
    required this.subjects,
  });
}
