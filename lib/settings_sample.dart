import 'package:flutter/material.dart';

class SettingsSample extends StatefulWidget {
  const SettingsSample({super.key});

  @override
  State<SettingsSample> createState() => _SettingsSampleState();
}

class _SettingsSampleState extends State<SettingsSample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color(0xff075E54),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          const ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(
                "https://randomuser.me/api/portraits/men/21.jpg",
              ),
            ),
            title: Text("John Doe"),
            subtitle: Text("Hey there! I am using WhatsApp."),
            trailing: Icon(Icons.qr_code),
          ),
          Divider(),

          ListTile(
            leading: const Icon(Icons.key, color: Colors.teal),
            title: const Text("Account"),
            subtitle: const Text("Privacy, security, change number"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.chat, color: Colors.teal),
            title: const Text("Chats"),
            subtitle: const Text("Theme, wallpapers, chat history"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.teal),
            title: const Text("Notifications"),
            subtitle: const Text("Message, group & call tones"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.data_usage, color: Colors.teal),
            title: const Text("Storage and data"),
            subtitle: const Text("Network usage, auto-download"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.help, color: Colors.teal),
            title: const Text("Help"),
            subtitle: const Text("Help center, contact us, privacy policy"),
            onTap: () {},
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.people, color: Colors.teal),
            title: const Text("Invite a friend"),
            onTap: () {},
          ),

          const SizedBox(height: 20),

          // --- ADDED: from Facebook row ---
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 9),
                Text('from ', style: TextStyle(color: Colors.grey)),
                Text(
                  "Facebook",
                  style: TextStyle(color: Colors.black, fontSize: 15),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
