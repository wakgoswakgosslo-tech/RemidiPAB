
import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {

  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(

          "Welcome",

        ),

        centerTitle: true,

      ),

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment:

                MainAxisAlignment.center,

            children: [

              const Text(

                "Welcome to SpaceNews Core Application",

                textAlign: TextAlign.center,

                style: TextStyle(

                  fontSize: 24,

                  fontWeight:

                      FontWeight.bold,

                ),

              ),

              const SizedBox(

                height: 20,

              ),

              Image.network(

                'https://images.unsplash.com/photo-1495020689067-958852a7765e',

                width: 300,

                height: 200,

                fit: BoxFit.cover,

                errorBuilder:

                    (

                  context,

                  error,

                  stackTrace,

                ) {

                  return const Icon(

                    Icons.image,

                    size: 100,

                  );

                },

              ),

              const SizedBox(

                height: 30,

              ),

              ElevatedButton(

                onPressed: () {

                  Navigator.pushNamed(

                    context,

                    '/home',

                  );

                },

                child: const Text(

                  "Get Started",

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}

