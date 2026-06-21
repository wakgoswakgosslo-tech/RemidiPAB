import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {

  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    String nama = "Frasyanda Dwi Wahyu Ahmad Putra 1462300110";
    String email = "ahmad@gmail.com";
    String instagram = "@ahmad";

    return Scaffold(

      appBar: AppBar(

        title: const Text("Profile"),

        centerTitle: true,

      ),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const CircleAvatar(

              radius: 50,

              child: Icon(

                Icons.person,

                size: 50,

              ),

            ),

            const SizedBox(height: 20),

            Text(

              nama,

              style: const TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 10),

            Text(

              email,

              style: const TextStyle(

                fontSize: 16,

              ),

            ),

            const SizedBox(height: 10),

            Text(

              instagram,

              style: const TextStyle(

                fontSize: 16,

                color: Colors.blue,

              ),

            ),

            const SizedBox(height: 30),

            ElevatedButton(

              onPressed: () {

                Navigator.pushNamedAndRemoveUntil(

                  context,

                  '/register',

                  (route) => false,

                );

              },

              child: const Text(

                "Logout",

              ),

            ),

          ],

        ),

      ),

    );

  }

}