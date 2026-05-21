import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/blog/blogDetail_screen.dart';

class BlogScreen extends StatefulWidget {
  const BlogScreen({super.key});

  @override
  State<BlogScreen> createState() => _BlogScreenState();
}

class _BlogScreenState extends State<BlogScreen> {
  List blogList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchBlog();
  }

  Future<void> fetchBlog() async {
    setState(() => isLoading = true);

    var url = Uri.parse("https://akashsir.in/myapi/atecom1/api/api-list-blog.php");

    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    });

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
          
      setState(() {
        blogList = data['blog_arr'];
        print(blogList.toString());
      });
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Blog")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: blogList.length,
              itemBuilder: (context, index) {
                var item = blogList[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              BlogDetailScreen(blog: item),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        
                        Image.network(
                          item['blog_image'],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['blog_title'],
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),

                              SizedBox(height: 5),

                              Text(
                                item['blog_date'],
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}


//Hello Good morning sir, thanks for this oportunity, first of all im Yogesh makvana from bhavnanagr and currently im living in ahmedabad and i have completed my BCA at president institute if computer application which is affilated with gujrat university and now im searching for best ooppurtunity and 
//in mobile application devlopment in Flutter which is crossplatform for creating aaplication forn both android and ios , i have completes my many project in localdatabase firebase getex block 