import 'package:flutter/material.dart';

class Callscreen extends StatefulWidget {
  const Callscreen({super.key});

  @override
  State<Callscreen> createState() => _CallscreenState();
}

class _CallscreenState extends State<Callscreen> {
  List<Map<String, dynamic>> calltile = [
    {
      "Avatar": "https://randomuser.me/api/portraits/men/21.jpg",
      "Name": "John Doe",
      "Date": "Today",
      "Time": "8:45",
      "Coming": Icons.call_made_rounded,
    },
    {
      "Avatar": "https://randomuser.me/api/portraits/women/32.jpg",
      "Name": "Emily Smith",
      "Date": "Yesterday",
      "Time": "6:30",
      "Coming": Icons.call_received_rounded,
    },
    {
      "Avatar": "https://randomuser.me/api/portraits/men/45.jpg",
      "Name": "Michael Johnson",
      "Date": "Today",
      "Time": "12:15",
      "Coming": Icons.call_made_rounded,
    },
    {
      "Avatar": "https://randomuser.me/api/portraits/women/12.jpg",
      "Name": "Sophia Williams",
      "Date": "28 Aug",
      "Time": "10:00",
      "Coming": Icons.call_received_rounded,
    },
    {
      "Avatar": "https://randomuser.me/api/portraits/men/77.jpg",
      "Name": "David Brown",
      "Date": "27 Aug",
      "Time": "4:50",
      "Coming": Icons.call_made_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xff075E54),
        child: const Icon(Icons.add_call),
      ),
      body: ListView.builder(
        itemCount: calltile.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(calltile[index]["Avatar"]),
            ),
            title: Text(
              calltile[index]["Name"],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.videocam, color: Colors.teal),
            subtitle: Row(
              children: [
                Icon(
                  calltile[index]["Coming"],
                  size: 16,
                  color: calltile[index]["Coming"] == Icons.call_made_rounded
                      ? Colors.green
                      : Colors.red,
                ),
                const SizedBox(width: 6),
                Text(calltile[index]["Date"]),
                const SizedBox(width: 6),
                Text(calltile[index]["Time"]),
              ],
            ),
          );
        },
      ),
    );
  }
}
