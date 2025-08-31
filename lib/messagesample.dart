import 'package:flutter/material.dart';

class Messagesample extends StatefulWidget {
  final String name;
  final String avatar;

  const Messagesample({super.key, required this.name, required this.avatar});

  @override
  State<Messagesample> createState() => _MessagesampleState();
}

class _MessagesampleState extends State<Messagesample> {
  List<Map<String, String>> messages = [
    {"sender": "friend", "text": "Hey! How are you?", "time": "10:30 AM"},
    {"sender": "me", "text": "Im good, how about you?", "time": "10:31 AM"},
    {
      "sender": "friend",
      "text": "Doing well! Dinner tonight?",
      "time": "10:32 AM",
    },
    {"sender": "me", "text": "Yes, sounds great!", "time": "10:33 AM"},
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffECE5DD),
      appBar: AppBar(
        backgroundColor: const Color(0xff075E54),
        foregroundColor: Colors.white,
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(widget.avatar)),
            SizedBox(width: 10),
            Text(widget.name),
          ],
        ),
        actions: [
          Icon(Icons.videocam_rounded),
          SizedBox(width: 20),
          Icon(Icons.call),
          SizedBox(width: 20),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Align(
                  alignment: messages[index]["sender"] == "me"
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    padding: EdgeInsets.all(10),
                    constraints: BoxConstraints(maxWidth: screenWidth * 0.7),
                    decoration: BoxDecoration(
                      color: messages[index]["sender"] == "me"
                          ? Color(0xffDCF8C6)
                          : Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          messages[index]["text"]!,
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 5),
                        Text(
                          messages[index]["time"]!,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Chat input bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Row(
              children: [
                // Expanded text box
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xff1f2c34),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.emoji_emotions_outlined,
                          color: Colors.grey[400],
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: "Message",
                              hintStyle: TextStyle(color: Colors.grey[400]),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Icon(Icons.attach_file, color: Colors.grey[400]),
                        SizedBox(width: 12),
                        Icon(Icons.camera_alt, color: Colors.grey[400]),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: 6),
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(0xff075E54),
                  child: Icon(Icons.mic, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
