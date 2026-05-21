import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/cart/cart_screen.dart';
import 'package:nexcart/screens/home/products_screen.dart';

class SubcategoryScreen extends StatefulWidget {
   SubcategoryScreen({super.key, required this.id});
   String id="";
  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  bool isLoading2=false;
  List subcategoryData=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchSubCategoryData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Colors.blue,
        title: Text('Subcategory'),
        centerTitle: true,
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
      body: Column(
        children: [
          SizedBox(height: 10),
      //   Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //  Padding(
      //    padding: const EdgeInsets.all(10),
      //    child: Text("Subcategory",style: TextStyle(
      //        fontSize: 15,
      //       ),),
      //  ),
      //  Padding(
      //    padding: const EdgeInsets.all(10),
      //    child: Text('See All'),
      //  ),
      //     ],
      //   ),
        isLoading2 ? Center(child: CircularProgressIndicator()):Expanded(
          child: GridView.builder(
           scrollDirection: Axis.vertical,
            shrinkWrap: true,
           //  physics: NeverScrollableScrollPhysics(),
            itemCount: subcategoryData.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
                       crossAxisSpacing: 10,
                       mainAxisSpacing: 10,
                       childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              var item = subcategoryData[index];
          
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                 onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductsScreen(idPath:item['sub_category_id'])));
                 },
                  child: Card(
                    elevation: 10,
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadiusGeometry.only(topLeft: Radius.circular(10),topRight: Radius.circular(10),bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10))
                   ),
                    child: Center(
                      child: Column(
                                children:[
                                         Stack(
                             children: [
                               Image.network(
                                 item['sub_category_image'],
                                 height: 140,
                                 // width: double.infinity,
                                 // scale: 0.8,
                                 fit: BoxFit.cover,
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
                                     "#${item['sub_category_id']}",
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
                                  SizedBox(height: 5),
                                  Text(item['sub_category_name'],style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),),
                                ],
                      ),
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

    Future<void>fetchSubCategoryData()async{
    setState(() {
      isLoading2 = true;
    });
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-list-subcategory.php?category_id=${widget.id}');
    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    });

    if(response.statusCode == 200){
      var data=json.decode(response.body);

      setState(() {
        subcategoryData = data['sub_category_list'];
      });
    }else{
      print('Error');
    }
    setState(() {
      isLoading2 = false;
    });
  }
}