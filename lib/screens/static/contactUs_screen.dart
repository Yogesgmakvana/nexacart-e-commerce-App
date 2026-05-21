import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ContactusScreen extends StatefulWidget {
  const ContactusScreen({super.key});

  @override
  State<ContactusScreen> createState() => _ContactusScreenState();
}

class _ContactusScreenState extends State<ContactusScreen> {

  @override
void initState() {
  super.initState();
  fetchContact();
}
List contactList = [];
bool isLoading = false;

Future<void> fetchContact() async {
  setState(() {
    isLoading = true;
  });

  var url = Uri.parse("https://akashsir.in/myapi/atecom1/api/api-contact-us.php");

   var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    });

  if (response.statusCode == 200) {
    var data = json.decode(response.body);

    setState(() {
      contactList = data['contact_us_data'];
    });
  }

  setState(() {
    isLoading = false;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Colors.cyan,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 40,
          ),
            Expanded(
  child: isLoading
      ? Center(child: CircularProgressIndicator())
      : ListView.builder(
          itemCount: contactList.length,
          itemBuilder: (context, index) {
            var item = contactList[index];

            return Card(
              margin: EdgeInsets.all(10),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// PHONE
                    Row(
                      children: [
                        Icon(Icons.call, color: Colors.green),
                        SizedBox(width: 10),
                        Text(item['contact_us_number']),
                      ],
                    ),

                    SizedBox(height: 10),

                    /// EMAIL
                    Row(
                      children: [
                        Icon(Icons.email, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(item['contact_us_email']),
                      ],
                    ),

                    SizedBox(height: 10),

                    /// ADDRESS
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.location_on, color: Colors.red),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(item['contact_us_address']),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    /// MAP BUTTON
                    ElevatedButton.icon(
                      onPressed: () {
                        print(item['google_map_url']); // open later
                      },
                      icon: Icon(Icons.map),
                      label: Text("Open Map"),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
)
        ],
      ),
    );
  }
}