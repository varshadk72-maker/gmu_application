
import 'package:flutter/material.dart';

void main() {
  runApp(const StudentApp());
}

// ============================================================
// APP
// ============================================================

class StudentApp extends StatefulWidget {
  const StudentApp({super.key});

  @override
  State<StudentApp> createState() => _StudentAppState();
}

class _StudentAppState extends State<StudentApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Hub',
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: StudentHomePage(
        isDarkMode: isDarkMode,
        onThemeChanged: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),
    );
  }
}

// ============================================================
// MODELS
// ============================================================

class Course {
  final String title;
  final String description;
  final String instructor;
  final IconData icon;
  final Color color;
  double progress;

  Course({
    required this.title,
    required this.description,
    required this.instructor,
    required this.icon,
    required this.color,
    required this.progress,
  });
}

class Task {
  final String title;
  final String subject;
  final DateTime dueDate;
  bool completed;

  Task({
    required this.title,
    required this.subject,
    required this.dueDate,
    this.completed = false,
  });
}

// ============================================================
// HOME PAGE
// ============================================================

class StudentHomePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeChanged;

  const StudentHomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  int selectedIndex = 0;

  String studentName = 'Alex Johnson';
  String studentEmail = 'alex@student.com';

  final TextEditingController searchController = TextEditingController();

  final List<Course> courses = [
    Course(
      title: 'Flutter Development',
      description: 'Learn to build beautiful mobile applications.',
      instructor: 'Flutter Instructor',
      icon: Icons.phone_android,
      color: Colors.indigo,
      progress: 0.75,
    ),
    Course(
      title: 'Python Programming',
      description: 'Learn Python and programming fundamentals.',
      instructor: 'Python Instructor',
      icon: Icons.code,
      color: Colors.green,
      progress: 0.50,
    ),
    Course(
      title: 'Data Structures',
      description: 'Learn algorithms, lists, trees and graphs.',
      instructor: 'DS Instructor',
      icon: Icons.account_tree,
      color: Colors.orange,
      progress: 0.30,
    ),
    Course(
      title: 'Artificial Intelligence',
      description: 'Explore AI and machine learning.',
      instructor: 'AI Instructor',
      icon: Icons.smart_toy,
      color: Colors.purple,
      progress: 0.20,
    ),
    Course(
      title: 'Database Management',
      description: 'SQL, databases and data management.',
      instructor: 'DB Instructor',
      icon: Icons.storage,
      color: Colors.teal,
      progress: 0.60,
    ),
  ];

  final List<Task> tasks = [
    Task(
      title: 'Flutter UI Assignment',
      subject: 'Flutter Development',
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
    Task(
      title: 'Python Practice',
      subject: 'Python Programming',
      dueDate: DateTime.now().add(const Duration(days: 2)),
    ),
    Task(
      title: 'Data Structures Quiz',
      subject: 'Data Structures',
      dueDate: DateTime.now().add(const Duration(days: 4)),
    ),
    Task(
      title: 'Database Project',
      subject: 'Database Management',
      dueDate: DateTime.now().add(const Duration(days: 6)),
    ),
  ];

  int get completedTasks => tasks.where((t) => t.completed).length;

  int get pendingTasks => tasks.where((t) => !t.completed).length;

  double get overallProgress {
    if (tasks.isEmpty) return 0;
    return completedTasks / tasks.length;
  }

  // ==========================================================
  // SEARCH
  // ==========================================================

  List<Course> get filteredCourses {
    final query = searchController.text.toLowerCase().trim();

    if (query.isEmpty) return courses;

    return courses.where((course) {
      return course.title.toLowerCase().contains(query) ||
          course.description.toLowerCase().contains(query);
    }).toList();
  }

  List<Task> get filteredTasks {
    final query = searchController.text.toLowerCase().trim();

    if (query.isEmpty) return tasks;

    return tasks.where((task) {
      return task.title.toLowerCase().contains(query) ||
          task.subject.toLowerCase().contains(query);
    }).toList();
  }

  // ==========================================================
  // NAVIGATION
  // ==========================================================

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
      searchController.clear();
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void openCourse(Course course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CourseDetailsPage(course: course),
      ),
    );
  }

  void openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NotificationsPage(tasks: tasks),
      ),
    );
  }

  // ==========================================================
  // PROFILE EDIT
  // ==========================================================

  void editProfile() {
    final nameController = TextEditingController(text: studentName);
    final emailController = TextEditingController(text: studentEmail);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                ),
              ),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    emailController.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  studentName = nameController.text.trim();
                  studentEmail = emailController.text.trim();
                });

                Navigator.pop(dialogContext);
                showMessage('Profile updated successfully');
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // ADD TASK
  // ==========================================================

  void addTask() {
    final titleController = TextEditingController();
    final subjectController = TextEditingController();

    DateTime selectedDate = DateTime.now().add(
      const Duration(days: 1),
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              title: const Text('Add Assignment'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Assignment title',
                      ),
                    ),
                    TextField(
                      controller: subjectController,
                      decoration: const InputDecoration(
                        labelText: 'Subject',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Due date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                    ),
                    TextButton.icon(
                      icon: const Icon(Icons.calendar_month),
                      label: const Text('Choose date'),
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: dialogContext,
                          initialDate: selectedDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                        );

                        if (pickedDate != null) {
                          setDialogState(() {
                            selectedDate = pickedDate;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty ||
                        subjectController.text.trim().isEmpty) {
                      showMessage('Please enter title and subject');
                      return;
                    }

                    setState(() {
                      tasks.add(
                        Task(
                          title: titleController.text.trim(),
                          subject: subjectController.text.trim(),
                          dueDate: selectedDate,
                        ),
                      );
                    });

                    Navigator.pop(dialogContext);
                    showMessage('Task added successfully');
                  },
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ==========================================================
  // TASK ACTIONS
  // ==========================================================

  void toggleTask(Task task) {
    setState(() {
      task.completed = !task.completed;
    });

    showMessage(
      task.completed ? 'Task completed!' : 'Task reopened',
    );
  }

  void deleteTask(Task task) {
    setState(() {
      tasks.remove(task);
    });

    showMessage('Task deleted');
  }

  // ==========================================================
  // PAGE SELECTION
  // ==========================================================

  Widget getCurrentPage() {
    switch (selectedIndex) {
      case 0:
        return buildDashboard();
      case 1:
        return buildCoursesPage();
      case 2:
        return buildTasksPage();
      case 3:
        return buildProfilePage();
      default:
        return buildDashboard();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ==========================================================
  // MAIN UI
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? 'Student Hub'
              : selectedIndex == 1
              ? 'Courses'
              : selectedIndex == 2
              ? 'Assignments'
              : 'Profile',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
            onPressed: openNotifications,
          ),
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            tooltip: 'Change Theme',
            onPressed: widget.onThemeChanged,
          ),
        ],
      ),

      body: SafeArea(
        child: getCurrentPage(),
      ),

      floatingActionButton: selectedIndex == 2
          ? FloatingActionButton.extended(
        onPressed: addTask,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      )
          : null,

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: changePage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // DASHBOARD
  // ==========================================================

  Widget buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hello, $studentName 👋',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          const Text('Welcome back! Keep learning every day.'),
          const SizedBox(height: 20),

          buildSearchBar(),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: buildStatCard(
                  'Courses',
                  '${courses.length}',
                  Icons.book,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: buildStatCard(
                  'Pending',
                  '$pendingTasks",
                  Icons.assignment,
                  Colors.orange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: buildStatCard(
                  'Completed',
                  '$completedTasks',
                  Icons.check_circle,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: buildStatCard(
                  'Progress',
                  '${(overallProgress * 100).toInt()}%',
                  Icons.trending_up,
                  Colors.purple,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Courses',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => changePage(1),
                child: const Text('See All'),
              ),
            ],
          ),

          ...filteredCourses.take(3).map(buildCourseCard),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Upcoming Tasks',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => changePage(2),
                child: const Text('See All'),
              ),
            ],
          ),

          ...filteredTasks.where((t) => !t.completed).take(3).map(buildTaskCard),

          if (filteredTasks.where((t) => !t.completed).isEmpty)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text('No pending tasks. Great job! 🎉'),
            ),
        ],
      ),
    );
  }

  // ==========================================================
  // SEARCH BAR
  // ==========================================================

  Widget buildSearchBar() {
    return TextField(
      controller: searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'Search courses or tasks...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: searchController.text.isNotEmpty
            ? IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            searchController.clear();
            setState(() {});
          },
        )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  // ==========================================================
  // STATISTICS CARD
  // ==========================================================

  Widget buildStatCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // COURSE CARD
  // ==========================================================

  Widget buildCourseCard(Course course) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => openCourse(course),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: course.color.withOpacity(0.15),
                    child: Icon(course.icon, color: course.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          course.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Text('${(course.progress * 100).toInt()}%'),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: course.progress,
                color: course.color,
                minHeight: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // COURSES PAGE
  // ==========================================================

  Widget buildCoursesPage() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: buildSearchBar(),
        ),
        Expanded(
          child: filteredCourses.isEmpty
              ? const Center(child: Text('No courses found'))
              : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: filteredCourses.length,
            itemBuilder: (context, index) {
              return buildCourseCard(filteredCourses[index]);
            },
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // TASK CARD
  // ==========================================================

  Widget buildTaskCard(Task task) {
    final daysLeft = task.dueDate.difference(DateTime.now()).inDays;

    final dueText = task.completed
        ? 'Completed'
        : daysLeft < 0
        ? 'Overdue'
        : daysLeft == 0
        ? 'Due today'
        : 'Due in $daysLeft day(s)';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Checkbox(
          value: task.completed,
          onChanged: (_) => toggleTask(task),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.completed
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text('${task.subject} • $dueText'),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () => deleteTask(task),
        ),
      ),
    );
  }

  // ==========================================================
  // TASKS PAGE
  // ==========================================================

  Widget buildTasksPage() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: buildSearchBar(),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: buildStatCard(
                  'Pending',
                  '$pendingTasks',
                  Icons.pending_actions,
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: buildStatCard(
                  'Completed',
                  '$completedTasks',
                  Icons.task_alt,
                  Colors.green,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Expanded(
          child: filteredTasks.isEmpty
              ? const Center(child: Text('No tasks found'))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredTasks.length,
            itemBuilder: (context, index) {
              return buildTaskCard(filteredTasks[index]);
            },
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // PROFILE
  // ==========================================================

  Widget buildProfilePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 55,
            backgroundColor: Colors.indigo,
            child: Icon(
              Icons.person,
              size: 65,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            studentName,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(studentEmail),

          const SizedBox(height: 25),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit),
                  title: const Text('Edit Profile'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: editProfile,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.book),
                  title: const Text('My Courses'),
                  trailing: Text('${courses.length}'),
                  onTap: () => changePage(1),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.assignment),
                  title: const Text('My Assignments'),
                  trailing: Text('${tasks.length}'),
                  onTap: () => changePage(2),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('Notifications'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: openNotifications,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  ),
                  title: Text(
                    widget.isDarkMode ? 'Light Mode' : 'Dark Mode',
                  ),
                  trailing: Switch(
                    value: widget.isDarkMode,
                    onChanged: (_) => widget.onThemeChanged(),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Student Hub',
                  applicationVersion: '1.0.0',
                  applicationLegalese: 'Student productivity application',
                );
              },
              icon: const Icon(Icons.info_outline),
              label: const Text('About Student Hub'),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// COURSE DETAILS
// ============================================================

class CourseDetailsPage extends StatelessWidget {
  final Course course;

  const CourseDetailsPage({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 45,
                backgroundColor: course.color.withOpacity(0.15),
                child: Icon(
                  course.icon,
                  size: 45,
                  color: course.color,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                course.title,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Center(
              child: Text(
                course.description,
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Course Progress',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: course.progress,
                      color: course.color,
                      minHeight: 8,
                    ),
                    const SizedBox(height: 10),
                    Text('${(course.progress * 100).toInt()}% completed'),
                  ],
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Instructor'),
                subtitle: Text(course.instructor),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.library_books),
                title: const Text('Description'),
                subtitle: Text(course.description),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Course Modules',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ModuleTile(number: 1, title: 'Introduction', completed: true),
            ModuleTile(number: 2, title: 'Fundamentals', completed: true),
            ModuleTile(number: 3, title: 'Intermediate Concepts', completed: false),
            ModuleTile(number: 4, title: 'Advanced Topics', completed: false),
            ModuleTile(number: 5, title: 'Final Project', completed: false),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// COURSE MODULE
// ============================================================

class ModuleTile extends StatelessWidget {
  final int number;
  final String title;
  final bool completed;

  const ModuleTile({
    super.key,
    required this.number,
    required this.title,
    required this.completed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text('$number'),
        ),
        title: Text(title),
        trailing: Icon(
          completed ? Icons.check_circle : Icons.play_circle_outline,
          color: completed ? Colors.green : Colors.grey,
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(title),
              content: Text(
                completed
                    ? '$title is completed."
                    : '$title module is ready to start.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ============================================================
// NOTIFICATIONS
// ============================================================

class NotificationsPage extends StatelessWidget {
  final List<Task> tasks;

  const NotificationsPage({
    super.key,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final pending = tasks.where((task) => !task.completed).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: pending.isEmpty
          ? const Center(
        child: Text('No notifications. You are all caught up!'),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pending.length,
        itemBuilder: (context, index) {
          final task = pending[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.notifications_active),
              ),
              title: Text(task.title),
              subtitle: Text(
                '${task.subject} • Due ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
    );
  }
}
