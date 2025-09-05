import 'package:flutter/material.dart';

Widget drawer(context){
  return ListView(
    padding: EdgeInsets.zero,
    children: [
       UserAccountsDrawerHeader(accountName: Text('Ravi saini'), accountEmail: Text('ravi@gmail.com'),),
      SizedBox(height: 10,),
      ListTile(
        leading: const Icon(Icons.edit),
        title: const Text('Got Idea!'),
        onTap: () {
          Navigator.pop(context); // Drawer बंद करने के लिए
        },
      ),
      Divider(),
      ListTile(
        leading: const Icon(Icons.list),
        title: const Text('My Ideas'),
        onTap: () {
          Navigator.pop(context);
        },
      ),
      Divider(),
      ListTile(
        leading: const Icon(Icons.star),
        title: const Text('Rate Us'),
        onTap: () {
          Navigator.pop(context);
        },
      ), Divider(),
      ListTile(
        leading: const Icon(Icons.question_mark),
        title: const Text('About Us'),
        onTap: () {
          Navigator.pop(context);
        },
      ), Divider(),
      ListTile(
        leading: const Icon(Icons.share),
        title: const Text('Share App'),
        onTap: () {
          Navigator.pop(context);
        },
      ),
      Divider(),
      ListTile(
        leading: const Icon(Icons.settings),
        title: const Text('Settings'),
        onTap: () {
          Navigator.pop(context);
        },
      ),
      SizedBox(height: 250,),

      Align(
        alignment: Alignment.bottomCenter,
          child: Text('Version 1.0.0')),

    ],
  );
}
