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

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 🔥 HEADER
        const Text(
          "Settings",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        // 🔥 ACCOUNT CARD
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              radius: 25,
              child: Icon(Icons.person),
            ),
            title: const Text("Wendy Baldicanas"),
            subtitle: const Text("Flutter Developer"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        ),

        const SizedBox(height: 20),

        // 🔥 PREFERENCES
        const Text(
          "Preferences",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text("Dark Mode"),
                secondary: const Icon(Icons.dark_mode),
                value: darkMode,
                onChanged: (value) {
                  setState(() => darkMode = value);
                },
              ),
              const Divider(height: 1),

              SwitchListTile(
                title: const Text("Notifications"),
                secondary: const Icon(Icons.notifications),
                value: notifications,
                onChanged: (value) {
                  setState(() => notifications = value);
                },
              ),
              const Divider(height: 1),

              SwitchListTile(
                title: const Text("Biometric Login"),
                secondary: const Icon(Icons.fingerprint),
                value: biometric,
                onChanged: (value) {
                  setState(() => biometric = value);
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 🔥 GENERAL
        const Text(
          "General",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text("About App"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              const Divider(height: 1),

              ListTile(
                leading: const Icon(Icons.help),
                title: const Text("Help & Support"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              const Divider(height: 1),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout"),
                onTap: () {},
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        // 🔥 VERSION
        const Center(
          child: Text(
            "Version 1.0.0",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }
}

