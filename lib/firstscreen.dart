import 'package:flutter/material.dart';
import 'package:task_11/appimage.dart';
import 'seconedscreen.dart';

import 'package:google_fonts/google_fonts.dart';

class Firstscreen extends StatefulWidget {
  const Firstscreen({super.key});

  @override
  State<Firstscreen> createState() => _FirstscreenState();
}

int count = 0;

int count1 = 0;

class _FirstscreenState extends State<Firstscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEDE7F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("flutter app", style: GoogleFonts.aboreto(fontSize: 20)),
        actions: [
          Icon(Icons.settings_applications),
          IconButton(onPressed: () {}, icon: Icon(Icons.import_contacts)),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.asset(
                  Appimages.car,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "the most famose car in the 60ths.",

                style: GoogleFonts.alexBrush(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                """You can buy, sell, or research cars online using platforms like Cars.com, Autotrader, CarGurus, CarMax, and CARFAX, whBuying a Car""",
                style: GoogleFonts.alexBrush(fontSize: 25),
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        count++;
                      });
                    },
                    icon: Icon(Icons.add),
                  ),
                  Text("$count"),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        count--;
                      });
                    },
                    icon: Icon(Icons.remove),
                  ),
                  SizedBox(width: 100),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                    ),
                    child: Text(
                      "Add to cart",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        count1++;
                      });
                    },
                    icon: Icon(Icons.add),
                  ),
                  Text("$count1"),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        count1--;
                      });
                    },
                    icon: Icon(Icons.remove),
                  ),
                  SizedBox(width: 100),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Seconedscreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                    ),
                    child: Text(
                      "to next screen",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
