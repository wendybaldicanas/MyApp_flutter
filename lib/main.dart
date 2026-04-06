import 'package:flutter/material.dart';

// Import pages
import 'pages/home.dart';
import 'pages/profile.dart';
import 'pages/message.dart';
import 'pages/settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    ProfilePage(),
    MessagePage(),
    SettingsPage(),
  ];

  void changePage(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  // ANIMATIONS & TRANSITIONS (Fade + Slide)
  Widget buildAnimatedPage() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),

      // TRANSITION ANIMATION (Fade + Slide)
      transitionBuilder: (child, animation) {
        final slide = Tween(
          begin: const Offset(0.2, 0),
          end: Offset.zero,
        ).animate(animation);

        return FadeTransition( // 🔥 FADE TRANSITION
          opacity: animation,
          child: SlideTransition( // 🔥 SLIDE TRANSITION
            position: slide,
            child: child,
          ),
        );
      },

      child: KeyedSubtree(
        key: ValueKey(currentIndex),
        child: pages[currentIndex],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✨ APPBAR (can be animated later)
      appBar: AppBar(
        title: const Text("My App"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.purple],
            ),
          ),
        ),
      ),

      // DRAWER
      drawer: Drawer(
        child: Column(
          children: [
            // IMPLICIT ANIMATION (AnimatedContainer)
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.purple],
                ),
              ),
              child: const SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(radius: 30, child: Icon(Icons.person)),
                    SizedBox(height: 10),
                    Text(
                      "Wendy User",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    Text(
                      "Student Developer",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),

            drawerItem(Icons.home, "Home", 0),
            drawerItem(Icons.person, "Profile", 1),
            drawerItem(Icons.message, "Message", 2),
            drawerItem(Icons.settings, "Settings", 3),
          ],
        ),
      ),

      // ANIMATED BODY
      body: buildAnimatedPage(),

      // IMPLICIT ANIMATION (Floating button scaling)
      floatingActionButton: AnimatedScale(
        scale: 1.0,
        duration: const Duration(milliseconds: 300),
        child: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
      ),

      // BOTTOM NAV WITH ANIMATION
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),

          // IMPLICIT ANIMATION (AnimatedContainer)
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            child: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: changePage,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.grey,
              backgroundColor: Colors.white,
              elevation: 10,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: "Profile"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.message), label: "Message"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.settings), label: "Settings"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // DRAWER ITEM WITH FADE ANIMATION
  Widget drawerItem(IconData icon, String title, int index) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300), // 🔥 FADE
      opacity: 1,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        selected: currentIndex == index,
        selectedTileColor: Colors.blue.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        onTap: () {
          changePage(index);
          Navigator.pop(context);
        },
      ),
    );
  }
}