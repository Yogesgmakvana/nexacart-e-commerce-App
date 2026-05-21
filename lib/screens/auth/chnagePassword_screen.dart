import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/utils/validators.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChnagepasswordScreen extends StatefulWidget {
  const ChnagepasswordScreen({super.key});

  @override
  State<ChnagepasswordScreen> createState() => _ChnagepasswordScreenState();
}

class _ChnagepasswordScreenState extends State<ChnagepasswordScreen> {
  final _formKeyChangePass=GlobalKey<FormState>();
  final oldPassController=TextEditingController();
  final newPassController=TextEditingController();
  final confirmPassController=TextEditingController();

      @override
void dispose() {
  oldPassController.dispose();
  newPassController.dispose();
  confirmPassController.dispose();
  super.dispose();
}

  String mymsg="";
   String idw="";
   getdata()async{
    SharedPreferences preferences= await SharedPreferences.getInstance();
    final String action = await preferences.getString('userID')??"";
    setState(() {
      idw = action;
    });    
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              
              Padding(
                padding: const EdgeInsets.all(10),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Form(
                          key:_formKeyChangePass,
                          child: Column(
                          children: [
                             SizedBox(
                              height: 30,
                            ),
                            //name
                            TextFormField(
                                controller: oldPassController,
                                validator: Validators.passwordValidateChangePass,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.grey.shade200,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,

                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  hint: Text('Old Password'),
                                  prefixIcon: Icon(Icons.person),
                                ),
                              ),
                             SizedBox(
                              height: 20,
                            ),
                            //gender
                            TextFormField(
                               controller:newPassController,
                              validator: Validators.passwordValidateChangePass,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('new password'),
                                prefixIcon: Icon(Icons.person_pin_rounded),
                              ),
                            ),
                             SizedBox(
                              height: 20,
                            ),
                            //email
                            TextFormField(
                               controller: confirmPassController,
                              validator: Validators.passwordValidateChangePass,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('confirm password'),
                                prefixIcon: Icon(Icons.alternate_email),
                              ),
                            ),
                             SizedBox(
                              height: 20,
                            ),
                          ],
                        ),),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: InkWell(
                          onTap: () {
                           
                            if(_formKeyChangePass.currentState!.validate()){
                                 chnagePass();
                            }
                          },
                          child: Container(
                            height: 60,
                            width:double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.deepOrangeAccent,
                            ),
                            child: Center(
                              child: Text('Chnage Password',style: TextStyle(
                                fontSize: 15,
                              ),),
                            ),
                          ),
                        ),
                      ),
                     
                    
                      Text("${mymsg}"),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

   Future<void>chnagePass()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-change-password.php');
     var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
   
    var response = await http.post(url,body: {
      "user_id":idw,
      "opass":oldPassController.text,
      "npass":newPassController.text,
      "cpass":confirmPassController.text,
    }, headers: {
      'Authorization': 'Bearer $token',
    },);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
       setState(() {
           mymsg = data['message'];
       });
      
    }
  }

  
}