import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/auth/login_screen.dart';

class ForgotpassScreen extends StatefulWidget {
  const ForgotpassScreen({super.key});

  @override
  State<ForgotpassScreen> createState() => _ForgotpassScreenState();
}

class _ForgotpassScreenState extends State<ForgotpassScreen> {
  final _formKeyforgot=GlobalKey<FormState>();
  final emailforgotController=TextEditingController();
  bool isShow1=true;
  String flag2="";
  String mymsg2="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            SizedBox(
              height: 100,

            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Form(
                key: _formKeyforgot,
                child: Column(
                children: [
                                              //email
                            TextFormField(
                               controller: emailforgotController,
                              validator: emailforgotValidate,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('email'),
                                prefixIcon: Icon(Icons.alternate_email),
                              ),
                            ),
                             SizedBox(
                              height: 30,
                            ),
                             Text(mymsg2),
                             SizedBox(
                              height: 20,
                             ),
                            // bforgot password button
                            Padding(
                        padding: const EdgeInsets.all(12),
                        child: InkWell(
                          onTap: () {
                            if(_formKeyforgot.currentState!.validate()){
                                 forgot();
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
                              child: Text('Forgot Password',style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                              ),),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                       Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          
                          InkWell(
                            onTap: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
                            },
                            child: Text('<- Go to Login')),
                            
                        ],
                      ),
                     
                     
                ],
              )),
            )
          ],
        ),
      ),
    );
  }

   Future<void>forgot()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-user-forgot-password.php');
     var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
   
    var response = await http.post(url,body: {
      "user_email":emailforgotController.text,
    }, headers: {
      'Authorization': 'Bearer $token',
    },);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
       setState(() {
           mymsg2 = data['message'];
       });
      // if (flag2 == "1") {
      //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password forgot')));
          
      // } 
      
    }
  }

  String? emailforgotValidate(String? value){
    if( value == null  || value.isEmpty){
      return "Please Enter Email";
    }
    if(!value.contains('@')){
             return "Please enter valid email";
    }
    return null;
  }
}