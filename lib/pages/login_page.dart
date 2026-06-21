
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {

  LoginPage({super.key});

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(

          "Login",

        ),

        centerTitle: true,

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment:

              MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.account_circle,

              size: 100,

            ),

            const SizedBox(

              height: 20,

            ),

            TextField(

              controller:

                  emailController,

              decoration:

                  const InputDecoration(

                labelText:

                    "Email",

                border:

                    OutlineInputBorder(),

              ),

            ),

            const SizedBox(

              height: 20,

            ),

            TextField(

              controller:

                  passwordController,

              obscureText: true,

              decoration:

                  const InputDecoration(

                labelText:

                    "Password",

                border:

                    OutlineInputBorder(),

              ),

            ),

            const SizedBox(

              height: 30,

            ),

            ElevatedButton(

              onPressed: () {

                Navigator.pushNamed(

                  context,

                  '/welcome',

                );

              },

              style:

                  ElevatedButton.styleFrom(

                minimumSize:

                    const Size(

                  double.infinity,

                  50,

                ),

              ),

              child: const Text(

                "Login",

                style: TextStyle(

                  fontSize: 18,

                ),

              ),

            ),

            const SizedBox(

              height: 20,

            ),

            TextButton(

              onPressed: () {

                Navigator.pushNamed(

                  context,

                  '/register',

                );

              },

              child: const Text(

                "Belum punya akun? Register",

              ),

            ),

          ],

        ),

      ),

    );

  }

}
