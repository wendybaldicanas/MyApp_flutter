import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: 1,
      child: ListView(
        children: [
          // 🔥 HEADER WITH HERO + ANIMATION
          Container(
            padding: const EdgeInsets.symmetric(vertical: 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.purple],
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTapDown: (_) => setState(() => scale = 0.9),
                  onTapUp: (_) => setState(() => scale = 1),
                  child: AnimatedScale(
                    scale: scale,
                    duration: const Duration(milliseconds: 150),
                    child: Hero(
                      tag: "profile-avatar",
                      child: const CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person,
                            size: 50, color: Colors.blue),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Wendy Baldicanas",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Flutter Developer",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 STATS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              ProfileStat(title: "Posts", value: "24"),
              ProfileStat(title: "Followers", value: "1.2K"),
              ProfileStat(title: "Following", value: "180"),
            ],
          ),

          const SizedBox(height: 20),

          // 🔥 BUTTONS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("Edit Profile"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("Share"),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 ACCOUNT SECTION
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Account",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: const [
                ProfileOption(icon: Icons.person, title: "My Account"),
                Divider(height: 1),
                ProfileOption(icon: Icons.lock, title: "Privacy"),
                Divider(height: 1),
                ProfileOption(icon: Icons.settings, title: "Settings"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🔥 STATS
class ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const ProfileStat({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

// 🔥 OPTION TILE WITH TAP EFFECT
class ProfileOption extends StatefulWidget {
  final IconData icon;
  final String title;

  const ProfileOption(
      {super.key, required this.icon, required this.title});

  @override
  State<ProfileOption> createState() => _ProfileOptionState();
}

class _ProfileOptionState extends State<ProfileOption> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => scale = 0.97),
      onTapUp: (_) => setState(() => scale = 1),
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        child: ListTile(
          leading: Icon(widget.icon),
          title: Text(widget.title),
          trailing:
              const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        ),
      ),
    );
  }
}