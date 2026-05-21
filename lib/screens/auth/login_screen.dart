import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nexcart/screens/auth/forgotPass_screen.dart';
import 'package:nexcart/screens/home/home_screen.dart';
import 'package:nexcart/screens/auth/signup_screen.dart';
import 'package:nexcart/utils/validators.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKeylogin = GlobalKey<FormState>();
  final emailloginController = TextEditingController();
  final passwordloginController = TextEditingController();

  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  @override
  void dispose() {
    emailloginController.dispose();
    passwordloginController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  bool isShow1 = true;
  bool isLoading = false;

  String flag1 = "";
  String mymsg1 = "";

  String userid = "";
  String name = "";
  String email = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  SizedBox(height: 100),

                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Form(
                      key: _formKeylogin,
                      child: Column(
                        children: [
                          /// EMAIL
                          TextFormField(
                            focusNode: emailFocus,
                            // autofocus: true,
                            controller: emailloginController,
                            textInputAction: TextInputAction.next,
                            onFieldSubmitted: (value) {
                              FocusScope.of(context).requestFocus(
                                passwordFocus,
                              ); 
                            },

                            validator: Validators.emailloginValidate,
                            keyboardType: TextInputType.emailAddress,

                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Email',
                              prefixIcon: Icon(Icons.alternate_email),
                            ),
                          ),

                          SizedBox(height: 20),

                          /// PASSWORD
                          TextFormField(
                            focusNode: passwordFocus,
                            obscureText: isShow1,
                            controller: passwordloginController,
                            validator: Validators.passwordloginValidate,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Password',
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isShow1 = !isShow1;
                                  });
                                },
                                icon: Icon(
                                  isShow1
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 30),

                          Text(mymsg1, style: TextStyle(color: Colors.red)),

                          /// LOGIN BUTTON
                          SizedBox(height: 10),
                          InkWell(
                            onTap: () {
                              if (_formKeylogin.currentState!.validate()) {
                                login();
                              }
                            },
                            child: Container(
                              height: 55,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.deepOrangeAccent,
                              ),
                              child: Center(
                                child: Text(
                                  'Login',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 20),

                          /// NAVIGATION ROW
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text("Don't have account?"),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignupScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Sign up',
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ForgotpassScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Forgot?',
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  /// ================= LOGIN FUNCTION =================
  Future<void> login() async {
    setState(() {
      isLoading = true;
    });

    var url = Uri.parse('https://akashsir.in/myapi/atecom1/api/api-login.php');

    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";

    try {
      var response = await http.post(
        url,
        body: {
          "user_email": emailloginController.text,
          "user_password": passwordloginController.text,
        },
        headers: {'Authorization': 'Bearer $token'},
      );

      print("Response: ${response.body}");

      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        setState(() {
          userid = data['user_id']?.toString() ?? "";
          flag1 = data['flag'] ?? "";
          mymsg1 = data['message'] ?? "";
          name = data['user_name'] ?? "";
          email = data['user_email'] ?? "";
        });

        if (flag1 == "1") {
          await addData();

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Login Successfully')));

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        }
      } else {
        setState(() {
          mymsg1 = "Server Error!";
        });
      }
    } catch (e) {
      print(e);
      setState(() {
        mymsg1 = "Something went wrong!";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  /// ================= SAVE DATA =================
  Future<void> addData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('userID', userid);
    await prefs.setString('userNAME', name);
    await prefs.setString('userEMAIL', email);
  }
}
