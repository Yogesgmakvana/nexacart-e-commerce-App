import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  bool isLoadingfaq=false;
  List faqData=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFAQ();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
      ),
      body: SafeArea(
        child: Column(
          children: [
              Center(child: Text('FAQ',style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),)),
             Expanded(
  child: isLoadingfaq
      ? Center(child: CircularProgressIndicator())
      : ListView.builder(
          itemCount: faqData.length,
          itemBuilder: (context, index) {
            var item = faqData[index];

            return Card(
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ExpansionTile(
                leading: Icon(Icons.help_outline),
                title: Text(
                  item['faq_question'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: Icon(Icons.arrow_circle_right),
                      title: Text(item['faq_answer']),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
)
              

              
          ],
        ),
      ),
    );
  }

  Future<void>getFAQ()async{
    setState(() {
      isLoadingfaq=true;
    });
    var url=Uri.parse('https://akashsir.in/myapi/atecom1/api/api-list-faq.php');
    var token = "1a7874cec4deaa6eaf9996ee497c3aaf";
    var response=await http.post(url,headers: {
      'Authorization':'Bearer $token',
    });

    if(response.statusCode == 200){
      var data=json.decode(response.body);

      setState(() {
        faqData = data['faq_arr'];
      });
    }else{
      print('Error');
    }
    setState(() {
      isLoadingfaq= false;
    });
  }

}