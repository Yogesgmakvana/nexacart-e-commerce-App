import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/cart/order_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isLoading = false;

  List cartList = [];
  String totalQty = "0";
  String grandTotal = "0";
  String idg = "";

  @override
  void initState() {
    super.initState();
    getdata();
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: const Text("My Cart"),
        backgroundColor: Colors.blue,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartList.isEmpty
              ? const Center(child: Text("Cart is empty"))
              : Column(
                  children: [
                    /// 🔥 CART LIST
                    Expanded(
                      child: ListView.builder(
                        itemCount: cartList.length,
                        itemBuilder: (context, index) {
                          var item = cartList[index];

                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                children: [
                                  /// 🔥 IMAGE
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      item['product_image'] ?? "",
                                      height: 80,
                                      width: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  /// 🔥 DETAILS
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item['product_name'],
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        const SizedBox(height: 5),

                                        Text(
                                          "₹${item['product_price']}",
                                          style: const TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 8),

                                        /// 🔥 QUANTITY CONTROL
                                        Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.remove,
                                                  size: 18),
                                              onPressed: () {
                                                int qty = int.parse(
                                                    item['product_qty']);

                                                if (qty > 1) {
                                                  updateCartQty(
                                                      item['cart_id'],
                                                      qty - 1,
                                                      index);
                                                }
                                              },
                                            ),

                                            Text(
                                              "${item['product_qty']}",
                                              style: const TextStyle(
                                                  fontWeight:
                                                      FontWeight.bold),
                                            ),

                                            IconButton(
                                              icon: const Icon(Icons.add,
                                                  size: 18),
                                              onPressed: () {
                                                int qty = int.parse(
                                                    item['product_qty']);

                                                updateCartQty(
                                                    item['cart_id'],
                                                    qty + 1,
                                                    index);
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  /// 🔥 DELETE BUTTON
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () {
                                      showDeleteDialog(
                                          item['cart_id'], index);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    /// 🔥 TOTAL SECTION
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 8,
                            offset: const Offset(0, -2),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Total Quantity",
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                              Text(totalQty),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Grand Total",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                              Text(
                                "₹$grandTotal",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          /// 🔥 CHECKOUT BUTTON
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14),
                              ),
                              onPressed: () {
                                print("Proceed to Checkout");
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderScreen()));
                              },
                              child: const Text(
                                "Checkout",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }

  /// 🔥 GET USER ID
  getdata() async {
    SharedPreferences preferences =
        await SharedPreferences.getInstance();

    idg = preferences.getString('userID') ?? "";
    fetchCartData();
  }

  /// 🔥 FETCH CART
  Future<void> fetchCartData() async {
    setState(() => isLoading = true);

    var url = Uri.parse(
        "https://akashsir.in/myapi/atecom1/api/api-list-cart.php");

    var response = await http.post(
      url,
      body: {"user_id": idg},
      headers: {
        'Authorization':
            'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
      },
    );

    if (response.statusCode == 200) {
      var data = json.decode(response.body);

      cartList = data['cart_list'] ?? [];
      totalQty = data['total_qty'] ?? "0";
      grandTotal = data['grand_total'] ?? "0";
    }

    setState(() => isLoading = false);
  }


  /// 🔥 UPDATE QTY API
  Future<void> updateCartQty(
      String cartId, int newQty, int index) async {

    /// instant UI update
    setState(() {
      cartList[index]['product_qty'] = newQty.toString();
    });

    var url = Uri.parse(
        "https://akashsir.in/myapi/atecom1/api/api-update-cart.php");

   var response= await http.post(
      url,
      body: {
        "cart_id": cartId,
        "product_qty": newQty.toString(),
      },
      headers: {
        'Authorization':
            'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
      },
    );
    if(response.statusCode == 200){
       var data=json.decode(response.body);
       print(data['message']);
    }

    fetchCartData();
  }

  /// 🔥 DELETE DIALOG
  void showDeleteDialog(String cartId, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Remove Item"),
        content: const Text("Are you sure?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              deleteCartItem(cartId, index);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  /// 🔥 DELETE API
  Future<void> deleteCartItem(
      String cartId, int index) async {

    /// instant remove
    setState(() {
      cartList.removeAt(index);
    });

    var url = Uri.parse(
        "https://akashsir.in/myapi/atecom1/api/api-delete-cart.php");

    await http.post(
      url,
      body: {"cart_id": cartId},
      headers: {
        'Authorization':
            'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
      },
    );

    fetchCartData();
  }
}