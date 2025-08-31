import 'package:flutter/material.dart';
import 'package:whatsapp_sample/messagesample.dart';

class ChatscreenSample extends StatefulWidget {
  const ChatscreenSample({super.key});
  @override
  State<ChatscreenSample> createState() => _ChatscreenSampleState();
}

class _ChatscreenSampleState extends State<ChatscreenSample> {
  List<Map<String, dynamic>> chats = [
    {
      "name": "Fuhad",
      "message": "Hey, how are you?",
      "time": "10:45 AM",
      "unread": 2,
      "avatar": "https://randomuser.me/api/portraits/men/11.jpg",
    },
    {
      "name": "Emma",
      "message": "Let's catch up later!",
      "time": "09:20 AM",
      "unread": 0,
      "avatar": "https://randomuser.me/api/portraits/women/22.jpg",
    },
    {
      "name": "Jaseem",
      "message": "Dinner at 8 tonight 🍽️",
      "time": "Yesterday",
      "unread": 5,
      "avatar": "https://randomuser.me/api/portraits/men/33.jpg",
    },
    {
      "name": "Aisha",
      "message": "Dont forget the meeting tomorrow.",
      "time": "8:15 AM",
      "unread": 1,
      "avatar": "https://randomuser.me/api/portraits/women/45.jpg",
    },
    {
      "name": "Rahul",
      "message": "Game night was fun!",
      "time": "Yesterday",
      "unread": 0,
      "avatar": "https://randomuser.me/api/portraits/men/55.jpg",
    },
    {
      "name": "Sara",
      "message": "Can you send the notes?",
      "time": "Monday",
      "unread": 3,
      "avatar": "https://randomuser.me/api/portraits/women/60.jpg",
    },
    {
      "name": "David",
      "message": "See you soon 👍",
      "time": "Sunday",
      "unread": 0,
      "avatar": "https://randomuser.me/api/portraits/men/70.jpg",
    },
    {
      "name": "Nora",
      "message": "Travel pics are amazing!",
      "time": "Saturday",
      "unread": 7,
      "avatar": "https://randomuser.me/api/portraits/women/80.jpg",
    },
    {
      "name": "Sara",
      "message": "Can you send the notes?",
      "time": "Monday",
      "unread": 3,
      "avatar": "https://randomuser.me/api/portraits/women/60.jpg",
    },
    {
      "name": "David",
      "message": "See you soon 👍",
      "time": "Sunday",
      "unread": 0,
      "avatar": "https://randomuser.me/api/portraits/men/70.jpg",
    },
    {
      "name": "Nora",
      "message": "Travel pics are amazing!",
      "time": "Saturday",
      "unread": 7,
      "avatar": "https://randomuser.me/api/portraits/women/80.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        foregroundColor: Colors.white,
        backgroundColor: Color(0xff075E54),
        onPressed: () {},
        child: Icon(Icons.message),
      ),
      backgroundColor: Colors.white,
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Messagesample(
                    name: chats[index]["name"],
                    avatar: chats[index]["avatar"],
                  ),
                ),
              );
            },
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(chats[index]["avatar"]),
            ),
            title: Text(
              chats[index]["name"],
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              chats[index]["message"],
              style: TextStyle(color: Colors.grey[700]),
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(chats[index]["time"]),
                const SizedBox(height: 5),
                chats[index]["unread"] > 0
                    ? Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Color(0xFF25D366),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          chats[index]["unread"].toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      )
                    : const SizedBox(height: 0, width: 0),
              ],
            ),
          );
        },
      ),
    );
  }
}
