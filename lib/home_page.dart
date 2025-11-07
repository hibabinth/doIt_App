import 'package:doit_app/event_module/screens/event_home_page.dart';
import 'package:doit_app/list_module/screens/list_home_page.dart';
import 'package:doit_app/notes_module/screens/notes_home_page.dart';
import 'package:doit_app/task_module/function/task_function.dart';
import 'package:doit_app/task_module/screens/task_home_page.dart';
import 'package:flutter/material.dart';
import 'package:doit_app/second_page.dart';
import 'package:doit_app/widgets/bottom_navbar.dart';
import 'package:doit_app/db/db_function.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userName = '';
  int totalTasks = 0;
  int pendingTasks = 0;

  // ✅ Now includes Home + 4 module pages (0–4)
  final List<Widget> _pages = const [
    SizedBox(), // placeholder for Home Dashboard
    TaskHomePage(),
    NotesHomePage(),
    ListHomePage(),
    EventHomePage(),
  ];

  static final ValueNotifier<int> selectedIndexNotifier = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadTaskCounts();
  }

  Future<void> _loadUserData() async {
    final user = await DBFunction.getCurrentUser();
    if (user != null) {
      setState(() {
        userName = user.name;
      });
    }
  }

  Future<void> _loadTaskCounts() async {
    final incompleteTasks = await TaskDB.getIncompleteTasksForCurrentUser();
    final completedTasks = await TaskDB.getCompletedTasksForCurrentUser();

    setState(() {
      totalTasks = incompleteTasks.length + completedTasks.length;
      pendingTasks = incompleteTasks.length;
    });
  }

  Future<void> logoutUser(BuildContext context) async {
    await DBFunction.logoutUser();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const SecondPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavbar(
        selectedIndexNotifier: selectedIndexNotifier,
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 221, 83, 104),
        title: const Text(
          'DoIt',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: () => logoutUser(context),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedIndexNotifier,
        builder: (context, value, _) {
          // ✅ index 0 shows Home Dashboard, others show respective pages
          if (value == 0) return _buildHomeDashboard();
          return _pages[value];
        },
      ),
    );
  }

  // 🏠 Home Dashboard
  Widget _buildHomeDashboard() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 221, 83, 104),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName.isNotEmpty
                        ? 'Welcome Back, $userName!'
                        : 'Welcome Back!',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ready to get things done?',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.check_circle_outline,
                        title: 'Tasks',
                        count: '$totalTasks',
                        color: const Color.fromARGB(255, 221, 83, 104),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.access_time,
                        title: 'Pending',
                        count: '$pendingTasks',
                        color: const Color(0xFFFFA7A7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                _buildActionButton(
                  icon: Icons.list_alt,
                  title: 'View All Upcoming Events',
                  subtitle: 'See your complete events list',
                  color: const Color(0xFFFFA7A7),
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFA7A7).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFFFA7A7),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.format_quote,
                        color: Color.fromARGB(255, 221, 83, 104),
                        size: 30,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Do it now. Sometimes "later" becomes "never".',
                          style: TextStyle(
                            color: Color.fromARGB(255, 221, 83, 104),
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🧱 Helper Widgets
  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String count,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 12),
          Text(
            count,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        selectedIndexNotifier.value = 4; // ✅ Navigate to Events tab
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: color,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 18),
          ],
        ),
      ),
    );
  }
}
