import 'package:flutter/material.dart';

class BlogDetailScreen extends StatelessWidget {
  final Map blog;

  const BlogDetailScreen({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Blog Detail")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// IMAGE
            Image.network(
              blog['blog_image'],
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// TITLE
                  Text(
                    blog['blog_title'],
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 5),

                  /// DATE
                  Text(
                    blog['blog_date'],
                    style: TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 15),

                  /// DETAIL
                  Text(
                    blog['blog_detail'],
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}