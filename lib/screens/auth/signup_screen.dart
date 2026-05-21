import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/auth/login_screen.dart';
import 'package:nexcart/utils/validators.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKeySignUp=GlobalKey<FormState>();
  final nameController=TextEditingController();
  final genderController=TextEditingController();
  final emailController=TextEditingController();
  final mobileController=TextEditingController();
  final addressController=TextEditingController();
  final passwordController=TextEditingController();

  final nameFocus=FocusNode();
  final genderFocus=FocusNode();
  final emailFocus=FocusNode();
  final mobileFocus=FocusNode();
  final addressFocus=FocusNode();
  final passwordFocus=FocusNode();

  @override
void dispose() {
  //controller dispose
  nameController.dispose();
  genderController.dispose();
  emailController.dispose();
  mobileController.dispose();
  addressController.dispose();
  passwordController.dispose();

  //focus dispose
  nameFocus.dispose();
  genderFocus.dispose();
  emailFocus.dispose();
  mobileFocus.dispose();
  addressFocus.dispose();
  passwordFocus.dispose();
  super.dispose();
}

  bool isShow=true;
  String flag="";
  String mymsg="";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                          key:_formKeySignUp,
                          child: Column(
                          children: [
                             SizedBox(
                              height: 30,
                            ),
                            //name
                            TextFormField(
                                focusNode: nameFocus,
                                autofocus: true,
                                textInputAction: TextInputAction.next,
                                onFieldSubmitted: (value) {
                                   FocusScope.of(context).requestFocus(genderFocus);
                                },
                                controller: nameController,
                                validator: Validators.nameValidate,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.grey.shade200,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,

                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  hint: Text('Name'),
                                  prefixIcon: Icon(Icons.person),
                                ),
                              ),
                             SizedBox(
                              height: 20,
                            ),
                            //gender
                            TextFormField(
                               focusNode: genderFocus,
                                textInputAction: TextInputAction.next,
                                onFieldSubmitted: (value) {
                                   FocusScope.of(context).requestFocus(emailFocus);
                                },
                               controller:genderController,
                              validator: Validators.genderValidate,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('gender'),
                                prefixIcon: Icon(Icons.person_pin_rounded),
                              ),
                            ),
                             SizedBox(
                              height: 20,
                            ),
                            //email
                            TextFormField(
                               focusNode: emailFocus,
                                textInputAction: TextInputAction.next,
                                onFieldSubmitted: (value) {
                                   FocusScope.of(context).requestFocus(mobileFocus);
                                },
                               controller: emailController,
                              validator: Validators.emailValidate,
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
                              height: 20,
                            ),
                            //mobile
                            TextFormField(
                               focusNode: mobileFocus,
                                textInputAction: TextInputAction.next,
                                onFieldSubmitted: (value) {
                                   FocusScope.of(context).requestFocus(addressFocus);
                                },
                               controller:mobileController,
                              validator:Validators.mobileValidate,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('phone'),
                                prefixIcon: Icon(Icons.call),
                              ),
                            ),
                             SizedBox(
                              height: 20,
                            ),
                            //address
                            TextFormField(
                               focusNode: addressFocus,
                                textInputAction: TextInputAction.next,
                                onFieldSubmitted: (value) {
                                   FocusScope.of(context).requestFocus(passwordFocus);
                                },
                               controller:addressController,
                              validator: Validators.addressValidate,
                              maxLines: 3,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('address'),
                                prefixIcon: Icon(Icons.maps_home_work_outlined),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            //password
                             TextFormField(
                               focusNode: passwordFocus,
                               textInputAction: TextInputAction.done,
                               onFieldSubmitted: (_) {
                                  FocusScope.of(context).unfocus();
                                },
                              obscureText: isShow,
                               controller:passwordController,
                              validator:Validators.passwordValidate,
                              decoration: InputDecoration(
                                 filled: true,
                                fillColor: Colors.grey.shade200,
                                border: OutlineInputBorder(
                                   borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hint: Text('password'),
                                prefixIcon: Icon(Icons.password_rounded),
                                suffixIcon: IconButton(onPressed:() {
                                  setState(() {
                                    isShow = !isShow;
                                  });
                                }, icon:Icon( isShow ? Icons.visibility_off : Icons.visibility))
                              ),
                            ),
                          ],
                        ),),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: InkWell(
                          onTap: () {
                           
                            if(_formKeySignUp.currentState!.validate()){
                                signUp();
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
                              child: Text('Sign up',style: TextStyle(
                                fontSize: 15,
                              ),),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text('Already have account?'),
                          InkWell(
                            onTap: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
                            },
                            child: Text('Login')),
                        ],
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


  Future<void>signUp()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-signup.php');
     var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
   
    var response = await http.post(url,body: {
      "user_name":nameController.text,
      "user_email":emailController.text,
      "user_gender":genderController.text,
      "user_mobile":mobileController.text,
      "user_address":addressController.text,
      "user_password":passwordController.text,
    }, headers: {
      'Authorization': 'Bearer $token',
    },);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
       setState(() {
           flag =data['flag'];
           mymsg = data['message'];
       });
      if (flag == "1") {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Succsessful Signup')));
          Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
      } 
      
    }
  }

 
}