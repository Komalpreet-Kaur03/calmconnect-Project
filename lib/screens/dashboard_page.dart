import 'package:calmconnect/screens/task_detail_page.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const HomeTab(),
    const ChatTab(),
    const SettingsTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🌈 Cheerful Background + Image
      body: Stack(
        children: [
          // Gradient background
          // Background gradient with transparency
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xCCFFDEE9), // darker pink (CC = 80% opacity)
                  Color(0xCCB5FFFC), // darker sky blue (CC = 80% opacity)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Cheerful sunflower image overlay
          Positioned.fill(
            child: Opacity(
              opacity: 0.15,
              child: Image.network(
                "assets/img_5.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Main Content (AppBar + Body)
          Column(
            children: [
              // Gradient AppBar
              Container(
                padding: const EdgeInsets.only(
                    top: 40, left: 16, right: 16, bottom: 16),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepOrangeAccent, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "🌞 Dashboard",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.notifications, color: Colors.white),
                  ],
                ),
              ),

              // Active Tab
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: _tabs[_currentIndex],
                ),
              ),
            ],
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade200, Colors.purple.shade200],
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey.shade700,
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}


// ================= Enhanced HomeTab =================
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  BuildContext? get context => null;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background gradient
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xEEFFDEE9),
                Color(0xEEB5FFFC),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Main content
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Hello, KOMALPREET KAUR!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Have a great day 😊',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.deepOrangeAccent,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/img_6.png'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Quick Action Cards
              SizedBox(
                height: 140,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _taskQuickCard(context),
                    _quickCard(Icons.bar_chart, 'Statistics', Colors.purple),
                    _quickCard(Icons.message, 'Messages', Colors.teal),
                    _quickCard(Icons.mood, 'Mood Tracker', Colors.pink),
                    _quickCard(Icons.self_improvement, 'Relaxation', Colors.indigo),
                    _quickCard(Icons.book, 'Journal', Colors.green),
                    _quickCard(Icons.format_quote, 'Quotes', Colors.deepPurple),
                    _quickCard(Icons.air, 'Breathing', Colors.blueGrey),
                    _quickCard(Icons.brightness_3, 'Sleep Tracker', Colors.blue),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Recent Activities
              const Text(
                'Recent Activities',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 12),

              _activityCard('Completed Task', 'You finished a task today!', Icons.check_circle, Colors.green),
              _activityCard('New Message', 'You have 3 unread messages', Icons.message, Colors.blue),
              _activityCard('Reminder', 'Don’t forget your meeting at 3 PM', Icons.access_time, Colors.orange),
              _activityCard('Mood Check-In', 'You logged your mood as Happy today!', Icons.mood, Colors.pink),
              _activityCard('Relaxation Session', 'You completed a 10-min meditation', Icons.self_improvement, Colors.indigo),
              _activityCard('Motivational Quote', '"Believe in yourself, you are stronger than you think."', Icons.format_quote, Colors.deepPurple),
              _activityCard('Breathing Exercise', 'You practiced 5 min deep breathing', Icons.air, Colors.blueGrey),
              _activityCard('Sleep Tracker', 'You slept for 7 hours last night 😴', Icons.brightness_3, Colors.blue),
            ],
          ),
        ),
      ],
    );
  }

  Widget _taskQuickCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to tasks page
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TasksPage(taskTitle: null, subtasks: [], color: null,)),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 150,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.orange.withOpacity(0.7), Colors.orange]),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.5),
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(2, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Icon(Icons.task_alt, color: Colors.white, size: 34),
            Spacer(),
            Text('Tasks',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _quickCard(IconData icon, String title, Color color) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context!).showSnackBar(
          SnackBar(content: Text('$title clicked!')),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 130,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color.withOpacity(0.7), color]),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.5),
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(2, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 34),
            const Spacer(),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _activityCard(String title, String subtitle, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: color.withOpacity(0.25),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {},
      ),
    );
  }
}

// New page for tasks with small attractive boxes
// TasksPage (The Grid View)
class TasksPage extends StatelessWidget {
  // 1. CLEANUP: Removed the unnecessary required parameters
  // since TasksPage defines its own 'tasks' list internally.
  const TasksPage({super.key, required taskTitle, required List<dynamic> subtasks, required color});

  final List<Map<String, dynamic>> tasks = const [
    {
      'title': 'Mood & Thought Tracking',
      'icon': Icons.mood,
      'color': Colors.pink,
      'subtasks': [
        'Daily Mood Check-in',
        'Gratitude Practice',
        'Worry Box',
        'Thought Reframing',
      ],
    },
    {
      'title': 'Mindfulness & Relaxation', // <--- This item is clickable
      'icon': Icons.self_improvement,
      'color': Colors.green,
      'subtasks': [
        'Meditation',
        'Deep Breathing',
        'Body Scan',
        'Mindful Walking',
      ],
    },
    {
      'title': 'Motivation & Behavior Change', // <--- This item is clickable
      'icon': Icons.emoji_objects,
      'color': Colors.orange,
      'subtasks': [
        'Set Personal Goals',
        'Positive Affirmations',
        'Daily Motivation',
        'Behavior Tracker',
      ],
    },
    {
      'title': 'Quick Coping Skills', // <--- This item is clickable
      'icon': Icons.flash_on,
      'color': Colors.yellow,
      'subtasks': [
        'Stress Ball Exercise',
        'Quick Meditation',
        'Deep Breath Pause',
        'Grounding Technique',
      ],
    },
    {
      'title': 'Social & Community', // <--- This item is clickable
      'icon': Icons.group,
      'color': Colors.teal,
      'subtasks': [
        'Join Discussion',
        'Share Experience',
        'Connect with Peers',
        'Community Challenge',
      ],
    },
    {
      'title': 'Personalization', // <--- This item is clickable
      'icon': Icons.person,
      'color': Colors.purple,
      'subtasks': [
        'Set Preferences',
        'Theme Customization',
        'Notification Settings',
        'Profile Setup',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks Categories'),
        backgroundColor: Colors.deepOrangeAccent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF5E1), Color(0xFFE0FFF4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: GridView.builder(
            itemCount: tasks.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.3,
            ),
            itemBuilder: (context, index) {
              final task = tasks[index];
              return GestureDetector(
                onTap: () {
                  // This is the working navigation:
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // It passes the title, color, and the list of subtasks
                      builder: (context) => TaskDetailPage(
                        taskTitle: task['title'] as String,
                        subtasks: List<String>.from(task['subtasks'] as List),
                        color: task['color'] as Color,
                      ),
                    ),
                  );
                },
                child: Container(
                  // ... (Grid item styling and display code) ...
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        task['color'].withOpacity(0.4),
                        task['color'].withOpacity(0.15),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: task['color'].withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(2, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 18,
                        child: Icon(task['icon'], color: task['color'], size: 24),
                      ),
                      const SizedBox(height: 6),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          task['title'] as String,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.grey[900],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ================= ChatTab =================
// --- START: MODIFIED CHAT TAB STATE ---
class ChatTab extends StatefulWidget {
  const ChatTab({super.key});

  @override
  State<ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends State<ChatTab> {
  final List<Map<String, dynamic>> messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  // --- MODIFIED: General-purpose keyword responses ---
  Future<String> _callExternalMentalHealthAPI(String input) async {
    await Future.delayed(const Duration(seconds: 2));
    input = input.toLowerCase();

    if (input.contains('hello') || input.contains('hi')) {
      return "Hello! I'm an AI assistant. How can I help you explore today?";
    } else if (input.contains('your name')) {
      return "I don't have a name. I'm a large language model created to assist you.";
    } else if (input.contains('flutter')) {
      return "Flutter is a great framework for building beautiful apps! What are you working on?";
    } else if (input.contains('weather')) {
      return "I can't check the current weather, but I can tell you that the forecast for learning something new is 100%!";
    } else if (input.contains('fact')) {
      return "Here's a fun fact: A single day on Venus is longer than a year on Venus.";
    } else if (input.contains('why')) {
      return "That's a great philosophical question! To understand 'why,' we often need to look at cause and effect.";
    } else if (input.contains('how are you')) {
      return "I am functioning optimally, thank you for asking! What's on your mind?";
    } else if (input.contains('bye') || input.contains('goodbye')) {
      return "It was great chatting with you! Come back anytime. 👋";
    } else {
      return "That's an interesting topic! Tell me more about it, or feel free to ask me anything else.";
    }
  }
  // --------------------------------------------------

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({"text": text, "isMe": true});
      _controller.clear();
      _isTyping = true;
    });

    _scrollToBottom();

    final botResponse = await _callExternalMentalHealthAPI(text);

    setState(() {
      messages.add({"text": botResponse, "isMe": false});
      _isTyping = false;
    });

    _scrollToBottom();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == messages.length) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text("Typing..."),
                    ),
                  );
                }

                final message = messages[index];
                return Align(
                  alignment: message["isMe"]
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      color: message["isMe"] ? Colors.deepPurple : Colors.grey[300],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(message["isMe"] ? 16 : 0),
                        bottomRight: Radius.circular(message["isMe"] ? 0 : 16),
                      ),
                    ),
                    child: Text(
                      message["text"],
                      style: TextStyle(
                        color: message["isMe"] ? Colors.white : Colors.black87,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _sendMessage,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.deepOrange,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// --- END: MODIFIED CHAT TAB STATE ---
// ================= SettingsTab =================

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _locationTracking = true;
  bool _sound = true;
  bool _vibration = true;
  bool _dailyReminder = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== Profile Header =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFF8EC5FC), Color(0xFFE0C3FC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: const Offset(2, 4),
                )
              ],
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundImage: NetworkImage(
                      'assets/img_5.png'),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'KOMALPREET KAUR',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'kaurkomalpreet63386@gmail.com',
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ===== General Settings =====
          const Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _settingsTile(Icons.notifications, 'Notifications',
              'Enable/disable notifications', _notifications, (val) {
                setState(() => _notifications = val);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Notifications ${val ? 'Enabled' : 'Disabled'}')),
                );
              }),
          _settingsTile(Icons.dark_mode, 'Dark Mode', 'Switch theme', _darkMode,
                  (val) {
                setState(() => _darkMode = val);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Dark Mode ${val ? 'Enabled' : 'Disabled'}')),
                );
              }),
          _settingsTile(Icons.location_on, 'Location Tracking',
              'Allow app to access location', _locationTracking, (val) {
                setState(() => _locationTracking = val);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Location Tracking ${val ? 'Enabled' : 'Disabled'}')),
                );
              }),
          _settingsTile(Icons.volume_up, 'Sound', 'Enable app sounds', _sound,
                  (val) {
                setState(() => _sound = val);
              }),
          _settingsTile(Icons.vibration, 'Vibration', 'Enable vibrations', _vibration,
                  (val) {
                setState(() => _vibration = val);
              }),
          _settingsTile(Icons.alarm, 'Daily Reminder', 'Receive daily mental health reminders',
              _dailyReminder, (val) {
                setState(() => _dailyReminder = val);
              }),

          const SizedBox(height: 24),

          // ===== Account Settings =====
          const Text(
            'Account & Privacy',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _menuTile(Icons.lock, 'Change Password', () {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Change Password Clicked')));
          }),
          _menuTile(Icons.privacy_tip, 'Privacy Policy', () {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Privacy Policy Clicked')));
          }),
          _menuTile(Icons.help, 'Help & Support', () {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Help & Support Clicked')));
          }),
          _menuTile(Icons.logout, 'Log Out', () {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged Out')));
          }),
        ],
      ),
    );
  }

  // ===== Toggle Setting Tile =====
  Widget _settingsTile(IconData icon, String title, String subtitle, bool value,
      Function(bool) onChanged) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Switch(
          value: value,
          onChanged: (val) => onChanged(val),
          activeColor: Colors.deepPurple,
        ),
      ),
    );
  }

  // ===== Menu Action Tile =====
  Widget _menuTile(IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// ================= ProfileTab =================

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  final TextEditingController _nameController =
  TextEditingController(text: "KOMALPREET KAUR");
  final TextEditingController _emailController =
  TextEditingController(text: "kaurkomalpreet63386@gmail.com");
  final TextEditingController _phoneController =
  TextEditingController(text: "+91 7087280663");
  final TextEditingController _bioController =
  TextEditingController(text: "Spreading positivity & happiness 🌸");
  final TextEditingController _ageController =
  TextEditingController(text: "22");
  final TextEditingController _genderController =
  TextEditingController(text: "Female");
  final TextEditingController _locationController =
  TextEditingController(text: "Punjab, India");
  final TextEditingController _goalsController =
  TextEditingController(text: "Focus on self-care & mindfulness");

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFDEE9), Color(0xFFB5FFFC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== Profile Header =====
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFA17F), Color(0xFFFFE26D), Color(0xFF84FAB0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 2,
                    offset: const Offset(2, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 55,
                        backgroundImage: NetworkImage(
                            "assets/img_5.png"), // smiling happy profile
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            // TODO: add image picker logic
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.camera_alt,
                                color: Colors.white, size: 20),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "KOMALPREET KAUR",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "kaurkomalpreet63386@gmail.com",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== Profile Info =====
            _profileField("Full Name", _nameController, Colors.orange),
            _profileField("Email", _emailController, Colors.pink),
            _profileField("Phone", _phoneController, Colors.green),
            _profileField("Age", _ageController, Colors.yellow[800]!),
            _profileField("Gender", _genderController, Colors.orange),
            _profileField("Location", _locationController, Colors.pink),
            _profileField("Bio", _bioController, Colors.green),
            _profileField("Goals", _goalsController, Colors.yellow[800]!),

            const SizedBox(height: 24),

            // ===== Action Buttons =====
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile Updated Successfully!")),
                );
              },
              icon: const Icon(Icons.save),
              label: const Text("Update Profile"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // Change password logic
              },
              icon: const Icon(Icons.lock),
              label: const Text("Change Password"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // Logout logic
              },
              icon: const Icon(Icons.logout),
              label: const Text("Log Out"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Profile Info Field =====
  Widget _profileField(
      String label, TextEditingController controller, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}



