import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/cart/cart_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductdetailScreen extends StatefulWidget {
  const ProductdetailScreen({super.key, required this.id_product});
  final String id_product;

  @override
  State<ProductdetailScreen> createState() => _ProductdetailScreenState();
}

class _ProductdetailScreenState extends State<ProductdetailScreen> {
  List productsDetailData = [];
  bool isLoadingdetail = false;
  bool isAddingToCart = false;
  bool isInWishlist=false;
  int quantity = 0;
  String idm = "";
  String message="";
  @override
  void initState() {
    super.initState();
    init();
  }
  @override
void didChangeDependencies() {
  super.didChangeDependencies();
  fetchProductDetailData(); // 🔥 auto refresh
}

  /// 🔥 INIT (clean approach)
  Future<void> init() async {
    await getdata();
    await fetchProductDetailData();
  }

  @override
  Widget build(BuildContext context) {
    var item =
        productsDetailData.isNotEmpty ? productsDetailData[0] : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Product Detail"),
        // actions: const [
        //   Icon(Icons.favorite_border),
        //   SizedBox(width: 10)
        // ],
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap:() {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
                
              } ,
              child: Icon(Icons.shopping_bag_rounded,color: Colors.white,)),
          ),
          IconButton(
            onPressed: ()async {
             await addWhishlist();
            },
            icon: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_border,
              color: isInWishlist ? Colors.red : Colors.white,
            ),
          ),
          SizedBox(width: 10)

        ],
      ),

      /// 🔥 BOTTOM BAR
      bottomNavigationBar: item == null
          ? const SizedBox()
          : Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  )
                ],
              ),
              child: Row(
                children: [
                  /// 🛒 ADD TO CART
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        if (quantity == 0) {
                          showMsg("Select quantity first");
                          return;
                        }

                        await addToCartAPI(isBuyNow: false);
                      },
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: item['is_product_in_cart'] == "1"
                              ? Colors.green
                              : Colors.orange,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: isAddingToCart
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                        Icons.add_shopping_cart,
                                        color: Colors.white),
                                    const SizedBox(width: 5),
                                    Text(
                                      item['is_product_in_cart'] == "1"
                                          ? 'Added'
                                          : 'Add To Cart',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight:
                                              FontWeight.bold),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  /// ⚡ BUY NOW
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        if (quantity == 0) {
                          showMsg("Select quantity first");
                          return;
                        }

                        await addToCartAPI(isBuyNow: true);
                      },
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Icon(Icons.flash_on,
                                color: Colors.white),
                            SizedBox(width: 5),
                            Text(
                              'Buy Now',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

      /// 🔥 BODY
      body: isLoadingdetail
          ? const Center(child: CircularProgressIndicator())
          : item == null
              ? const Center(child: Text("No Data"))
              : buildBody(item),
    );
  }

  Widget buildBody(dynamic item) {
    int availableQty = int.parse(item['product_quantity']);

    return ListView(
      children: [
        Center(child: Text(message,style: TextStyle(color: Colors.pink,fontWeight: FontWeight.bold),)),
        /// IMAGE
        Padding(
          padding: const EdgeInsets.all(12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              item['product_image'],
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),

        /// NAME + PRICE
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  item['product_name'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                "₹${item['product_price']}",
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        /// QUANTITY
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Available: $availableQty",
                style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold),
              ),
              qtyWidget(availableQty),
            ],
          ),
        ),

        const SizedBox(height: 20),

        /// DESCRIPTION
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Description',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(item['product_details']),
        ),
      ],
    );
  }

  Widget qtyWidget(int availableQty) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: () {
            if (quantity > 0) {
              setState(() => quantity--);
            }
          },
        ),
        Text("$quantity"),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            if (quantity < availableQty) {
              setState(() => quantity++);
            } else {
              showMsg("Max stock reached");
            }
          },
        ),
      ],
    );
  }

  /// 🔥 ADD TO CART API (COMMON)
  Future<void> addToCartAPI({required bool isBuyNow}) async {
    setState(() => isAddingToCart = true);

    var url = Uri.parse(
        "https://akashsir.in/myapi/atecom1/api/api-add-cart.php");

    var response = await http.post(
      url,
      body: {
        "user_id": idm,
        "product_id": widget.id_product,
        "product_qty": quantity.toString(),
      },
      headers: {
        'Authorization':
            'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
      },
    );

    if (response.statusCode == 200) {
      var data = json.decode(response.body);

      showMsg(data['message']);

      setState(() {
        productsDetailData[0]['is_product_in_cart'] = "1";
      });

      if (isBuyNow) {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const CartScreen()),
        );
      }
    } else {
      showMsg("Something went wrong");
    }

    setState(() => isAddingToCart = false);
  }

  /// 🔥 FETCH PRODUCT
  Future<void> fetchProductDetailData() async {
    setState(() => isLoadingdetail = true);

    var url = Uri.parse(
        "https://akashsir.in/myapi/atecom1/api/api-list-product.php?product_id=${widget.id_product}");

    var response = await http.post(url, headers: {
      'Authorization':
          'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
    });

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        productsDetailData = data['product_list'];
         isInWishlist = productsDetailData[0]['is_product_in_wishlist'] == "1";
      });
      
    }

    setState(() => isLoadingdetail = false);
  }

  /// 🔥 GET USER ID
  Future<void> getdata() async {
    SharedPreferences pref =
        await SharedPreferences.getInstance();
    idm = pref.getString('userID') ?? "";
  }

  /// 🔥 SNACKBAR
  void showMsg(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
        
  }


  Future<void>addWhishlist()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-add-wishlist.php');
    var tocken='1a7874cec4deaa6eaf9996ee497c3aaf';

    var response=await http.post(url,body: {
       "user_id":idm,
       "product_id":widget.id_product,
    }, headers: {
      'Authorization': 'Bearer $tocken',
    },);

    if (response.statusCode == 200) {
      var data=json.decode(response.body);
      setState(() {
         message = data['message'];
      });
       await fetchProductDetailData();
    }
   
  

  }
  
}