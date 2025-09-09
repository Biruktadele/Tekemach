import 'package:flutter/material.dart';
import 'package:tekemach/features/home/presentation/page/list_members.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _State();
}

class _State extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListMembersPage(),



      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20.0 , right: 5), // move up by 30 pixels
        child: FloatingActionButton(
          onPressed: () {
            debugPrint(MediaQuery.of(context).size.width.toString());
            debugPrint(MediaQuery.of(context).size.height.toString());
          },
          backgroundColor: Colors.blue,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat ,
    );
  }
}
