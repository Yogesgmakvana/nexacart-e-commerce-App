import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  String idw="";
  bool isLoadingw=false;
  List whishListData=[];

  @override
void initState() {
  super.initState();
  init();
}

Future<void> init() async {
  await getdata();           // ✅ pehle user id lo
  await getWhishListData();  // ✅ fir API call
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Text("Wishlist"),backgroundColor: Colors.pink,),
    
    body: isLoadingw
        ? Center(child: CircularProgressIndicator())
        : whishListData.isEmpty
            ? Center(child: Text("Wishlist is empty"))
            : ListView.builder(
                itemCount: whishListData.length,
                itemBuilder: (context, index) {
                  var item = whishListData[index];

                  return Card(
                    margin: EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    child: ListTile(
                      leading: Image.network(
                        item['product_image'],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      title: Text(item['product_name']),
                      subtitle:
                          Text("₹${item['product_price'] ?? "0"}"),
                          trailing: IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () {
                                      showDeleteDialog(
                                          item['wishlist_id'], index);
                                    },
                                  ),
                    ),
                  );
                },
              ),
  );
  }
  
  Future<void> getdata() async {
    SharedPreferences pref =
        await SharedPreferences.getInstance();
    idw = pref.getString('userID') ?? "";
  }

  Future<void> getWhishListData() async {
  setState(() {
    isLoadingw = true;
  });

  var url = Uri.parse(
      "https://akashsir.in/myapi/atecom1/api/api-list-wishlist.php");

  var response = await http.post(
    url,
    body: {
      "user_id": idw,
    },
    headers: {
      'Authorization':
          'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
    },
  );

  print(response.body); // 🔥 debug

  if (response.statusCode == 200) {
    var data = json.decode(response.body);

    setState(() {
      whishListData = data['wishlist'] ?? []; // ✅ FIX
    });
  }

  setState(() {
    isLoadingw = false;
  });
}


Future<void> removeWhishlist(String wishlistId, int index) async {
  var url = Uri.parse(
      "https://akashsir.in/myapi/atecom1/api/api-delete-wishlist.php");

  var response = await http.post(
    url,
    body: {
      "wishlist_id": wishlistId, // ✅ correct parameter
    },
    headers: {
      'Authorization':
          'Bearer 1a7874cec4deaa6eaf9996ee497c3aaf',
    },
  );

  if (response.statusCode == 200) {
    var data = json.decode(response.body);

    if (data['flag'] == "1") {
      setState(() {
        whishListData.removeAt(index); // ✅ remove AFTER success
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Item removed")),
      );
    }
  }
}
void showDeleteDialog(String wishlistId, int index) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Remove Item From Whishlist"),
      content: const Text("Are you sure?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            removeWhishlist(wishlistId, index); // ✅ pass id
          },
          child: const Text("Delete"),
        ),
      ],
    ),
  );
}
  
  
}