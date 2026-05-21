import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/utils/validators.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UpdateprofileScreen extends StatefulWidget {
  const UpdateprofileScreen({super.key});

  @override
  State<UpdateprofileScreen> createState() => _UpdateprofileScreenState();
}

class _UpdateprofileScreenState extends State<UpdateprofileScreen> {
  final _formKeyUpdate=GlobalKey<FormState>();
    final nameController=TextEditingController();
  final genderController=TextEditingController();
  final emailController=TextEditingController();
  final mobileController=TextEditingController();
  final addressController=TextEditingController();
      @override
void dispose() {
  nameController.dispose();
  genderController.dispose();
  emailController.dispose();
  mobileController.dispose();
  addressController.dispose();
  super.dispose();
}
  String idw="";
  var mymsg="";
  String name="";
  String gender="";
  String email="";
  String mobile="";
  String address="";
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
    // name = nameController.text;
    // gender = genderController.text;
    // email = emailController.text;
    // mobile = mobileController.text;
    // address = addressController.text;
    loadData();
  }
  Future<void> loadData() async {
  await getdata();        // pehle ID lao
  await getUserData();    // fir API call karo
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
                          key:_formKeyUpdate,
                          child: Column(
                          children: [
                             SizedBox(
                              height: 30,
                            ),
                            //name
                            TextFormField(
                                controller: nameController,
                                validator: Validators.nameValidateUpdate,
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
                               controller:genderController,
                              validator: Validators.genderValidateUpdate,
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
                               controller: emailController,
                              validator: Validators.emailValidateUpdate,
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
                               controller:mobileController,
                              validator:Validators.mobileValidateUpdate,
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
                               controller:addressController,
                              validator: Validators.addressValidateUpdate,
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
                          ],
                        ),),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: InkWell(
                          onTap: () {
                           
                            if(_formKeyUpdate.currentState!.validate()){
                              updateUserData();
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
                              child: Text('Update Detail',style: TextStyle(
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

  Future<void>getUserData()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-user-profile.php');
     var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
   
    var response = await http.post(url,body: {
      "user_id":idw,
    }, headers: {
      'Authorization': 'Bearer $token',
    },);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
      // 🔥 IMPORTANT: controller me data set karo
      nameController.text = data['user_name'] ?? "";
      genderController.text = data['user_gender'] ?? "";
      emailController.text = data['user_email'] ?? "";
      mobileController.text = data['user_mobile'] ?? "";
      addressController.text = data['user_address'] ?? "";
    });
      //  setState(() {
      //        print(data['message']); 
      //        name = data['user_name'];
      //        gender = data['user_gender'];
      //        email = data['user_email'];
      //        mobile = data['user_mobile'];
      //        address = data['user_address'];
      //  });
      
      
    }
  }

  Future<void>updateUserData()async{
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-user-update.php');
     var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
   
    var response = await http.post(url,body: {
      "user_id": idw,
      "user_name":nameController.text,
      "user_email":emailController.text,
      "user_gender":genderController.text,
      "user_mobile":mobileController.text,
      "user_address":addressController.text,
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