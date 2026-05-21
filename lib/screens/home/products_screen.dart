import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/cart/cart_screen.dart';
import 'package:nexcart/screens/products/productDetail_screen.dart';

class ProductsScreen extends StatefulWidget {
   ProductsScreen({super.key,required this.idPath});
  String idPath="";
  
  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  bool isLoadingr=false;
  List productsData=[];
  List producttitile=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchProductData();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Products'),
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
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(10),
        child:isLoadingr? Center(child: CircularProgressIndicator(),): GridView.builder(
         itemCount:productsData.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.65,
            ), itemBuilder: (context, index){
            var item =productsData[index];
          return  InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductdetailScreen(
                id_product:item['product_id'].toString(),
              )));
            },
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
            
                  // 🔥 IMAGE (auto height)
                  Expanded(
                    child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.network(
              item['product_image'],
              width: double.infinity,
              fit: BoxFit.cover,
            ),
                    ),
                  ),
            
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
            item['product_name'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
            
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
            "₹${item['product_price']}",
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
                    ),
                  ),
            
                  SizedBox(height: 5),
                ],
              ),
            ),
          );
        }),
      )),
    );
  }

  Future<void>fetchProductData()async{
    setState(() {
      isLoadingr = true;
    });
    var url=Uri.parse("https://akashsir.in/myapi/atecom1/api/api-list-product.php?sub_category_id=${widget.idPath}");
    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    });

    if(response.statusCode == 200){
      var data=json.decode(response.body);

      setState(() {
        productsData = data['product_list'];
        // producttitile = data['title'];
      });
    }else{
      print('Error');
    }
    setState(() {
      isLoadingr = false;
    });
  }
}