import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  dynamic mydata = [];

  @override
  void initState() {
    super.initState();
    apicall();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("E-Commerce App"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: mydata.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: mydata.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,

                // 👉 ITEMS SMALL KARNE KA MAIN PART
                childAspectRatio: 0.65,

                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),

              itemBuilder: (context, index) {
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // IMAGE SMALL
                      Expanded(
                        flex: 3,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8),
                          child: Image.network(
                            mydata[index]['image'],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      // TITLE
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          mydata[index]['title'],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 4),

                      // PRICE
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          "₹ ${mydata[index]['price']}",
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),
                    ],
                  ),
                );
              },
            ),

      bottomNavigationBar: const Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          "Developed by SAHIL MODI",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }

  void apicall() async {
    var url = Uri.parse('https://fakestoreapi.com/products');
    var response = await http.get(url);

    var jsondata = jsonDecode(response.body);

    setState(() {
      mydata = jsondata;
    });
  }
}
