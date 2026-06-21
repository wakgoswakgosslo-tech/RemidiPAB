
import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'detail_page.dart';
import 'favorite_page.dart';
import 'notification_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

}

class _HomePageState extends State<HomePage> {

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(

          "SpaceNews Core",

        ),

        centerTitle: true,

      ),

      body: FutureBuilder(

        future: ApiService().getNews(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(

              child: CircularProgressIndicator(),

            );

          }

          var data = snapshot.data['results'];

          return ListView.builder(

            itemCount: data.length,

            itemBuilder: (context, index) {

              return Card(

                margin: const EdgeInsets.all(10),

                child: ListTile(

                  leading: Image.network(

                    data[index]['image_url'] ?? '',

                    width: 80,

                    fit: BoxFit.cover,

                    errorBuilder:

                        (context, error, stackTrace) {

                      return const Icon(

                        Icons.image,

                        size: 50,

                      );

                    },

                  ),

                  title: Text(

                    data[index]['title'] ?? '',

                    maxLines: 2,

                    overflow: TextOverflow.ellipsis,

                  ),

                  subtitle: Text(

                    data[index]['news_site']

                    ??

                    data[index]['newsSite']

                    ??

                    '',

                  ),

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (context)

                        => DetailPage(

                          article: data[index],

                        ),

                      ),

                    );

                  },

                ),

              );

            },

          );

        },

      ),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: selectedIndex,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          setState(() {

            selectedIndex = index;

          });

          if (index == 1) {

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (context)

                    => const FavoritePage(),

              ),

            );

          }

          if (index == 2) {

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (context)

                    => const NotificationPage(),

              ),

            );

          }

          if (index == 3) {

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (context)

                    => const ProfilePage(),

              ),

            );

          }

        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(

              Icons.home,

            ),

            label: "Home",

          ),

          BottomNavigationBarItem(

            icon: Icon(

              Icons.favorite,

            ),

            label: "Favorite",

          ),

          BottomNavigationBarItem(

            icon: Icon(

              Icons.notifications,

            ),

            label: "Notification",

          ),

          BottomNavigationBarItem(

            icon: Icon(

              Icons.person,

            ),

            label: "Profile",

          ),

        ],

      ),

    );

  }

}
