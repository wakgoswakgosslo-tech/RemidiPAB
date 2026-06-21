
import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {

  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {

    List<String> notif = [

      "New Article",

      "Favorite Saved",

      "Breaking News",

    ];

    return Scaffold(

      appBar: AppBar(

        title: const Text(

          "Notification",

        ),

        centerTitle: true,

      ),

      body: ListView.builder(

        itemCount: notif.length,

        itemBuilder: (context, index) {

          return Card(

            margin: const EdgeInsets.all(10),

            child: ListTile(

              leading: const Icon(

                Icons.notifications,

              ),

              title: Text(

                notif[index],

              ),

            ),

          );

        },

      ),

    );

  }

}

