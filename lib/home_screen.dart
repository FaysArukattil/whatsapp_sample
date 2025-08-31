import 'package:flutter/material.dart';
import 'package:whatsapp_sample/callscreen.dart';
import 'package:whatsapp_sample/chatscreen_sample.dart';
import 'package:whatsapp_sample/settings_sample.dart';
import 'package:whatsapp_sample/status_sample.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.sizeOf(context).height;
    double screenwidth = MediaQuery.sizeOf(context).width;
    return DefaultTabController(
      initialIndex: 1,
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("WhatsApp"),
          backgroundColor: Color(0xff075E54),
          foregroundColor: Color.fromARGB(255, 255, 255, 255),
          titleTextStyle: TextStyle(fontSize: 20),
          actions: [
            PopupMenuButton(
              menuPadding: EdgeInsets.all(15),
              position: PopupMenuPosition.under,

              itemBuilder: (context) => [
                PopupMenuItem(value: "New Group", child: Text("New Group")),
                PopupMenuItem(value: "settings", child: Text("Settings")),
                PopupMenuItem(value: "Starred", child: Text("Starred")),
                PopupMenuItem(value: "Read all", child: Text("Read all")),
              ],
              onSelected: (value) {
                if (value == "settings") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsSample()),
                  );
                }
              },
            ),

            SizedBox(width: 10),
          ],
          bottom: TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            labelStyle: TextStyle(color: Colors.white),
            labelPadding: EdgeInsets.zero,
            isScrollable: true,
            tabAlignment: TabAlignment.start,

            tabs: [
              SizedBox(
                width: screenwidth * 0.15,
                child: Tab(child: Icon(Icons.camera_alt)),
              ),
              SizedBox(
                width: screenwidth * 0.2833,
                child: Tab(child: Text("CHATS")),
              ),
              SizedBox(
                width: screenwidth * 0.2833,
                child: Tab(child: Text("STATUS")),
              ),
              SizedBox(
                width: screenwidth * 0.2833,
                child: Tab(child: Text("CALLS")),
              ),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            Image.asset(
              'assets/images/camerasample.jpg',
              height: screenheight,
              width: screenwidth,
              fit: BoxFit.fitWidth,
            ),
            ChatscreenSample(),
            StatusSample(),
            Callscreen(),
          ],
        ),
      ),
    );
  }
}
