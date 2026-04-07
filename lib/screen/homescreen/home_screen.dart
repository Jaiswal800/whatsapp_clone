import 'package:flu_project/screen/calls/callscreen.dart';
import 'package:flu_project/screen/camera/camerascreen.dart';
import 'package:flu_project/screen/chats/chatscreen.dart';
import 'package:flu_project/screen/status/statusscreen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,

      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.camera_alt)),
              Tab(text: "CHATS"),
              Tab(text: "STATUS"),
              Tab(text: "CALLS"),
              //Tab(text: "SETTINGS"),
            ],
            indicatorColor: Colors.white,
          ),
          title: Text('WhatsApp'),
          toolbarHeight: 115,
          actions: [
            Padding(
              padding: const EdgeInsets.all(19.0),
              child: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/images/Search.png"),
              ),
            ),
          ],
        ),
        body: TabBarView(
          children: [
            Camerascreen(),
            ChatScreen(),
            StatusScreen(),
            Callscreen(),
            //Center(child: Text('Settings Screen')),
          ],
        ),
      ),
    );
  }
}
