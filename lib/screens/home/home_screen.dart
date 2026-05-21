import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/blog/blog_screen.dart';
import 'package:nexcart/screens/cart/cart_screen.dart';
import 'package:nexcart/screens/auth/chnagePassword_screen.dart';
import 'package:nexcart/screens/splash/confirm_splash.dart';
import 'package:nexcart/screens/static/contactUs_screen.dart';
import 'package:nexcart/screens/static/faq_screen.dart';
import 'package:nexcart/screens/auth/login_screen.dart';
import 'package:nexcart/screens/home/subcategory_screen.dart';
import 'package:nexcart/screens/profile/updateProfile_screen.dart';
import 'package:nexcart/screens/wishlist/wishlist_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> imgList = [
    "assets/banner1.jpg",
    "assets/banner2.jpg",
    "assets/banner3.jpg",
    "assets/banner4.jpg",
    "assets/banner5.jpg",
  ];
  int currentIndex = 0;
  
  List categoryData=[];
  bool isLoading1=false;
  bool isLoading2=false;
  List subcategoryData=[];
  
  bool isDark=false;

  final List<Map<String, String>> categoryList = [
  {
    "name": "Category",
    "image": "assets/category.png"
  },
  {
    "name": "SubCategory",
    "image": "assets/subCategory.png"
  },
  {
    "name": "products",
    "image": "assets/products.png"
  },
  {
    "name": "Shop",
    "image": "assets/shop.png"
  },
];
 

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   getdata();
   fetchCategoryData();
  //  fetchSubCategoryData();
  }

  String idw="";
  String name='';
  String email="";
  getdata()async{
    SharedPreferences preferences= await SharedPreferences.getInstance();
    final String action = await preferences.getString('userID')??"";
    final String action1 = await preferences.getString('userNAME')??"";
    final String action2 = await preferences.getString('userEMAIL')??"";
    setState(() {
      idw = action;
      name = action1;
      email = action2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text("nexaCart"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap:() {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
                
              } ,
              child: Icon(Icons.shopping_bag_rounded,color: Colors.white,)),
          ),
        ],
      ),
      drawer: Drawer(
        
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: UserAccountsDrawerHeader(currentAccountPicture: CircleAvatar(child: Text(idw)),accountName:Text(name), accountEmail: Text(email))),
            ),
             ListTile(
        leading: Icon(Icons.article),
        title: Text("Blog"),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>BlogScreen()));
        },
      ),

      ListTile(
        leading: Icon(Icons.help_outline),
        title: Text("FAQ"),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>FaqScreen()));
        },
      ),

      ListTile(
        leading: Icon(Icons.contact_mail),
        title: Text("Contact Us"),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ContactusScreen()));
        },
      ),
      ListTile(
        leading: Icon(Icons.favorite),
        title: Text("Whishlist"),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>WishlistScreen()));
        },
      ),

            InkWell(
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>ChnagepasswordScreen()));
              },
              child: ListTile(
                leading: Icon(Icons.change_circle_sharp),
                title: Text('Change Password'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            InkWell(
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>UpdateprofileScreen()));
              },
              child: ListTile(
                leading: Icon(Icons.settings),
                title: Text('Update profile'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),

            ListTile(
              trailing: Switch(value: isDark, onChanged:(value) {
                setState(() {
                  isDark = !isDark;
                });
              },),
              title:Text('Mode'),
            ),

             InkWell(
              onTap: ()async{
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear(); // 👈 clear data
                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
              },
               child: ListTile(
                leading: Icon(Icons.logout_outlined),
                title: Text('Logout'),
                
                           ),
             ),
            
          ],
        ),
      ),
      body: Column(
      children: [
      
        //  Slider
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CarouselSlider(
            options: CarouselOptions(
              height: 180,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 3),
              enlargeCenterPage: true,
              viewportFraction: 0.9,
              onPageChanged: (index, reason) {
                setState(() {
                  currentIndex = index;
                });
              },
            ),
            items: imgList.map((item) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(item),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      
        SizedBox(height: 10),
      
        // Dots Indicator (ghumne wala)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: imgList.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () {
                // tap pe bhi change ho
              },
              child: Container(
                width: currentIndex == entry.key ? 12 : 8,
                height: currentIndex == entry.key ? 12 : 8,
                margin: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == entry.key
                      ? Colors.blue
                      : Colors.grey,
                ),
              ),
            );
          }).toList(),
        ),
         SizedBox(
          height: 30,
         ),
        //gridview
      //  Expanded(
      //    child: Padding(
      //      padding: const EdgeInsets.all(8.0),
      //      child: GridView.builder(
      //        itemCount: categoryList.length,
      //        shrinkWrap: true,
      //        physics: NeverScrollableScrollPhysics(),
      //        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //          crossAxisCount: 2,
      //          crossAxisSpacing: 10,
      //          mainAxisSpacing: 10,
      //          childAspectRatio: 1,
      //        ),
      //        itemBuilder: (context, index) {
      //          return Card(
      //            elevation: 4,
      //            shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(12),
      //            ),
      //            child: Center(
      //       child: SingleChildScrollView(
      //         child: Column(
      //             children: [
      //               ClipRRect(
      //                 borderRadius: BorderRadiusGeometry.circular(15),
      //                 child: Image.asset(categoryList[index]['image']!,fit: BoxFit.cover,height: 120,width: double.infinity,)),
      //               Padding(
      //                 padding: const EdgeInsets.all(8.0),
      //                 child: Container(
      //                   height: 30,
      //                   width: double.infinity,
      //                   decoration: BoxDecoration(
      //                     borderRadius: BorderRadius.circular(10),
      //                     // color: Colors.blueGrey
      //                     gradient: LinearGradient(colors: [
      //                       Colors.blueAccent,
      //                       Colors.cyanAccent
      //                     ])
      //                   ),
      //                   child: Center(
      //                     child: Text(
      //                                   categoryList[index]['name']!,
      //                                   style: TextStyle(
      //                                     fontSize: 16,
      //                                     fontWeight: FontWeight.bold,
      //                                   ),
      //                                 ),
      //                   ),
      //                 ),
      //               ),
      //             ],
      //         ),
      //       ),
      //            ),
      //          );
      //        },
      //      ),
      //    ),
      //  )
        SizedBox(height: 10),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          SizedBox(width: 8),
          Text(
            "Category",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),

      InkWell(
        onTap: () {
          // TODO: Navigate to all categories
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 3),
              Icon(
                Icons.arrow_forward_ios,
                size: 12,
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    ],
  ),
),

isLoading1
    ? Center(child: CircularProgressIndicator())
    : Expanded(
        child: GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          itemCount: categoryData.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            var item = categoryData[index];

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                onTap: () {

                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SubcategoryScreen(id:item['category_id'].toString())));
                  // TODO: category_id pass kar sakte ho
                  // print(item['category_id']);
                },
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔥 IMAGE + ID
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                            child: Image.network(
                              item['category_image'],
                              height: 120,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "#${item['category_id']}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          item['category_name'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(height: 5),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          "Explore Now",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),


        
      ],
          ),
    );
  }

  Future<void>fetchCategoryData()async{
    setState(() {
      isLoading1 = true;
    });
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-list-category.php');
    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    });

    if(response.statusCode == 200){
      var data=json.decode(response.body);

      setState(() {
        categoryData = data['category_list'];
      });
    }else{
      print('Error');
    }
    setState(() {
      isLoading1 = false;
    });
  }


}

