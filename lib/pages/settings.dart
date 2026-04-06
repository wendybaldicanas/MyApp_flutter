import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;
  bool biometric = false;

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
      duration: const Duration(milliseconds: 500), // 🔥 FADE IN/OUT
      opacity: opacity,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Settings",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          //  IMPLICIT ANIMATION (Card scaling)
          AnimatedScale(
            scale: opacity,
            duration: const Duration(milliseconds: 400),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const ListTile(
                leading: CircleAvatar(child: Icon(Icons.person)),
                title: Text("Wendy Baldicanas"),
                subtitle: Text("Flutter Developer"),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                //  IMPLICIT ANIMATION (Switch changes)
                SwitchListTile(
                  value: darkMode,
                  onChanged: (val) => setState(() => darkMode = val),
                  title: const Text("Dark Mode"),
                  secondary: const Icon(Icons.dark_mode),
                ),
                const Divider(),

                SwitchListTile(
                  value: notifications,
                  onChanged: (val) =>
                      setState(() => notifications = val),
                  title: const Text("Notifications"),
                  secondary: const Icon(Icons.notifications),
                ),
                const Divider(),

                SwitchListTile(
                  value: biometric,
                  onChanged: (val) =>
                      setState(() => biometric = val),
                  title: const Text("Biometric Login"),
                  secondary: const Icon(Icons.fingerprint),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Center(
            child: Text(
              "Version 1.0.0",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}