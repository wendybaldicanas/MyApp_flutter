import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double opacity = 0;

  @override
  void initState() {
    super.initState();

    //  STAGGERED + FADE IN ANIMATION 
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() => opacity = 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500), //  FADE ANIMATION
      opacity: opacity,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔥 HEADER WITH SLIDE + FADE
          AnimatedSlide(
            duration: const Duration(milliseconds: 400),
            offset: opacity == 1 ? Offset.zero : const Offset(0, -0.3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome 👋",
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Have a great day!",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const CircleAvatar(child: Icon(Icons.person))
              ],
            ),
          ),

          const SizedBox(height: 20),

          //  SEARCH BAR WITH FADE
          AnimatedOpacity(
            duration: const Duration(milliseconds: 600), // 🔥 FADE
            opacity: opacity,
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // FEATURED CARD (IMPLICIT + SCALE ANIMATION)
          GestureDetector(
            onTap: () {},
            child: AnimatedScale(
              scale: opacity == 1 ? 1 : 0.9, // 🔥 SCALE ANIMATION
              duration: const Duration(milliseconds: 400),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300), // 🔥 IMPLICIT
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("🔥 Featured",
                        style: TextStyle(color: Colors.white)),
                    SizedBox(height: 10),
                    Text(
                      "Upgrade your app UI today!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // QUICK ACTIONS TITLE (FADE)
          AnimatedOpacity(
            duration: const Duration(milliseconds: 700),
            opacity: opacity,
            child: const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          // QUICK ACTIONS (STAGGERED ANIMATION)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              ActionButton(icon: Icons.message, label: "Chat"),
              ActionButton(icon: Icons.person, label: "Profile"),
              ActionButton(icon: Icons.settings, label: "Settings"),
              ActionButton(icon: Icons.star, label: "Favorites"),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            "Features",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // STAGGERED LIST ANIMATION (each item delayed)
          ...List.generate(
            5,
            (index) => AnimatedSlide(
              duration: Duration(milliseconds: 400 + (index * 100)),
              offset: opacity == 1 ? Offset.zero : const Offset(1, 0),
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 400 + (index * 100)),
                opacity: opacity,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300), // 🔥 IMPLICIT
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 5,
                        color: Colors.black.withOpacity(0.05),
                      )
                    ],
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.star),
                    ),
                    title: Text("Feature ${index + 1}"),
                    subtitle: const Text("This is a cool feature"),
                    trailing:
                        const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {},
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// BUTTON WITH TAP + SCALE ANIMATION
class ActionButton extends StatefulWidget {
  final IconData icon;
  final String label;

  const ActionButton({super.key, required this.icon, required this.label});

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => scale = 0.9),
      onTapUp: (_) => setState(() => scale = 1),

      // IMPLICIT ANIMATION (AnimatedScale)
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 150),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, color: Colors.blue),
            ),
            const SizedBox(height: 6),
            Text(widget.label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}