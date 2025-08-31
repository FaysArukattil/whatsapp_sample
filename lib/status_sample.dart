import 'package:flutter/material.dart';

class StatusSample extends StatefulWidget {
  const StatusSample({super.key});

  @override
  State<StatusSample> createState() => _StatusSampleState();
}

class _StatusSampleState extends State<StatusSample> {
  List<Map<String, dynamic>> recentUpdates = [
    {
      "name": "Alex",
      "time": "Today, 1:40 AM",
      "avatar": "https://randomuser.me/api/portraits/men/21.jpg",
    },
    {
      "name": "Maria",
      "time": "Today, 9:20 AM",
      "avatar": "https://randomuser.me/api/portraits/women/32.jpg",
    },
    {
      "name": "John",
      "time": "Today, 10:10 AM",
      "avatar": "https://randomuser.me/api/portraits/men/45.jpg",
    },
    {
      "name": "Emily",
      "time": "Today, 11:30 AM",
      "avatar": "https://randomuser.me/api/portraits/women/60.jpg",
    },
  ];

  List<Map<String, dynamic>> viewedUpdates = [
    {
      "name": "Mamooty",
      "time": "Yesterday, 10:40 AM",
      "avatar": "https://randomuser.me/api/portraits/men/44.jpg",
    },
    {
      "name": "Sophia",
      "time": "Yesterday, 11:15 AM",
      "avatar": "https://randomuser.me/api/portraits/women/53.jpg",
    },
    {
      "name": "Chris",
      "time": "Yesterday, 8:30 PM",
      "avatar": "https://randomuser.me/api/portraits/men/67.jpg",
    },
    {
      "name": "Olivia",
      "time": "Yesterday, 9:15 PM",
      "avatar": "https://randomuser.me/api/portraits/women/70.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xff075E54),
        onPressed: () {},
        child: const Icon(Icons.camera_alt),
      ),
      body: ListView(
        children: [
          // My Status
          ListTile(
            leading: Stack(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
                    "https://randomuser.me/api/portraits/men/11.jpg",
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xff25D366),
                    ),
                    padding: const EdgeInsets.all(2),
                    child: const Icon(Icons.add, size: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
            title: const Text("My Status"),
            subtitle: const Text("Tap to add status update"),
          ),

          // Recent Updates
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Recent updates",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentUpdates.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF25D366),
                      width: 3,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(
                      recentUpdates[index]["avatar"],
                    ),
                  ),
                ),
                title: Text(recentUpdates[index]["name"]),
                subtitle: Text(recentUpdates[index]["time"]),
              );
            },
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Viewed updates",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: viewedUpdates.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(viewedUpdates[index]["avatar"]),
                ),
                title: Text(viewedUpdates[index]["name"]),
                subtitle: Text(viewedUpdates[index]["time"]),
              );
            },
          ),
        ],
      ),
    );
  }
}
