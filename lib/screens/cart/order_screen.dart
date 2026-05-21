import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/home/home_screen.dart';
import 'package:nexcart/screens/splash/confirm_splash.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  var ido="";
  final _formKeyOrder=GlobalKey<FormState>();
  final shoppingNameController=TextEditingController();
  final shoppingMobileController=TextEditingController();
  final shoppingAddreddController=TextEditingController();
 
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
          SizedBox(
            height: 50,
          ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Form(
                  key: _formKeyOrder,
                  child:Column(
                  children: [
                    //name
                     TextFormField(
                      controller: shoppingNameController,
                      decoration: InputDecoration(
                        prefixIcon:Icon(Icons.person_2_outlined),
                        label: Text('Enter Shopping Name'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        )
                      ),
                     ),
                     SizedBox(
                      height: 20,
                     ),
                     //mobile
                      TextFormField(
                        controller: shoppingMobileController,
                        keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        prefixIcon:Icon(Icons.call),
                        label: Text('Enter Mobile Number'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        )
                      ),
                     ),
                     SizedBox(
                      height: 20,
                     ),
                     //addredd
                     TextFormField(
                      controller: shoppingAddreddController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        prefixIcon:Icon(Icons.home_work),
                        label: Text('Enter Address Number'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        )
                      ),
                     ),
                     SizedBox(
                      height: 20,
                     ),
                     //pyment method
                     ListTile(
                       title: TextButton(onPressed:() {
                             openDialog();
                          }, child: Text('Select Payment Method')),
                          leading: Icon(Icons.payment_outlined),
                     ),
                     SizedBox(
                      height: 30,
                     ),
                    ElevatedButton(onPressed:() {
                       if(_formKeyOrder.currentState!.validate()){
                            ConfirmOrder();
                       }
                    }, child:Text('Place Order')),
                  ],
                 )),
               )
            ],
          ),
        ),
      ),
    );
  }

  getData()async{
    SharedPreferences pref=await SharedPreferences.getInstance();
    ido = pref.getString('userID') ?? "";
  }

  Future<void>ConfirmOrder()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-add-order.php');
    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    },body: {
      "user_id":ido,
      "shipping_name":shoppingNameController.text,
      "shipping_mobile":shoppingMobileController.text,
      "shipping_address":shoppingAddreddController.text,
      "payment_method":mypy,
    });

    if(response.statusCode == 200){
        var data=json.decode(response.body);
        print(data['message']);

        if(data['flag']=="1"){
           Navigator.push(context, MaterialPageRoute(builder: (context)=>ConfirmSplash()));
          //  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Order Placed Succsessfully!')));
        }
    }
  }



 
 Future<void> openDialog() async {
  String selectedPayment = "cash";
  
 var result = await showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text('Select Payment Method'),

            /// 🔥 CONTENT (not actions)
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                RadioListTile(
                  value: "cash",
                  groupValue: selectedPayment,
                  onChanged: (val) {
                    setStateDialog(() {
                      selectedPayment = val!;
                    });
                  },
                  title: const Text("Cash on Delivery"),
                  secondary: const Icon(Icons.money),
                ),

                RadioListTile(
                  value: "upi",
                  groupValue: selectedPayment,
                  onChanged: (val) {
                    setStateDialog(() {
                      selectedPayment = val!;
                    });
                  },
                  title: const Text("UPI Payment"),
                  secondary: const Icon(Icons.account_balance),
                ),

                RadioListTile(
                  value: "card",
                  groupValue: selectedPayment,
                  onChanged: (val) {
                    setStateDialog(() {
                      selectedPayment = val!;
                    });
                  },
                  title: const Text("Credit / Debit Card"),
                  secondary: const Icon(Icons.credit_card),
                ),
              ],
            ),

            /// 🔥 ACTION BUTTONS
            actions: [
              // TextButton(
              //   onPressed: () => Navigator.pop(context),
              //   child: const Text("Cancel"),
              // ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, selectedPayment);
                },
                child: const Text("Continue"),
              ),
            ],
          );
        },
      );
    },
  );
  setState(() {
    mypy = result;
  });
  print(result); // cash / upi / card / null
}

String mypy="";

}