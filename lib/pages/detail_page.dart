
import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {

  final Map article;

  const DetailPage({
    super.key,
    required this.article,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  bool isFavorite = false;

  List favorites = [];

  void addFavorite() {

    setState(() {

      favorites.add(widget.article);

      isFavorite = true;

    });

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(

        content: Text(
          "Berita berhasil ditambahkan ke Favorite",
        ),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Detail Berita",
        ),

        centerTitle: true,

        actions: [

          IconButton(

            onPressed: () {

              addFavorite();

            },

            icon: Icon(

              Icons.favorite,

              color:

                  isFavorite

                  ? Colors.red

                  : Colors.grey,

            ),

          ),

        ],

      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: const EdgeInsets.all(16),

          child: Column(

            crossAxisAlignment:

                CrossAxisAlignment.start,

            children: [

              ClipRRect(

                borderRadius:

                    BorderRadius.circular(12),

                child: Image.network(

                  widget.article['image_url'] ?? '',

                  width: double.infinity,

                  height: 250,

                  fit: BoxFit.cover,

                  errorBuilder:

                      (

                    context,

                    error,

                    stackTrace,

                  ) {

                    return Container(

                      width: double.infinity,

                      height: 250,

                      color: Colors.grey[300],

                      child: const Center(

                        child: Icon(

                          Icons.image,

                          size: 80,

                        ),

                      ),

                    );

                  },

                ),

              ),

              const SizedBox(
                height: 20,
              ),

              Text(

                widget.article['title'] ?? '',

                style:

                    const TextStyle(

                  fontSize: 24,

                  fontWeight:

                      FontWeight.bold,

                ),

              ),

              const SizedBox(
                height: 10,
              ),

              Text(

                widget.article['news_site'] ?? '',

                style:

                    const TextStyle(

                  fontSize: 16,

                  color: Colors.grey,

                  fontStyle:

                      FontStyle.italic,

                ),

              ),

              const SizedBox(
                height: 20,
              ),

              const Text(

                "Summary",

                style: TextStyle(

                  fontSize: 20,

                  fontWeight:

                      FontWeight.bold,

                ),

              ),

              const SizedBox(
                height: 10,
              ),

              Text(

                widget.article['summary'] ?? '',

                style:

                    const TextStyle(

                  fontSize: 16,

                  height: 1.5,

                ),

                textAlign:

                    TextAlign.justify,

              ),

            ],

          ),

        ),

      ),

    );

  }

}

