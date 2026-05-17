import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_11/appimage.dart';

class Seconedscreen extends StatefulWidget {
  const Seconedscreen({super.key});

  @override
  State<Seconedscreen> createState() => _SeconedscreenState();
}

class _SeconedscreenState extends State<Seconedscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 174, 208, 208),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
        title: Text("Beach Town"),
        backgroundColor: const Color.fromARGB(255, 174, 208, 208),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 15),
            Center(
              child: SizedBox(
                width: 200,
                height: 250,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(Appimages.Beach_Twon, fit: BoxFit.cover),
                ),
              ),
            ),
            SizedBox(height: 15),
            Text(
              "Beach Twon : Appocalypse",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              "by Thomas Maxwell Harrison",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      "Rating",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("4.6", style: TextStyle(fontSize: 15)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "pages",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("240", style: TextStyle(fontSize: 15)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "lan",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("Eng", style: TextStyle(fontSize: 15)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "Audio",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("20 Hrs", style: TextStyle(fontSize: 15)),
                  ],
                ),
              ],
            ),

            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "After Officer Dean begins the investigation it becomes clear the disease is the beginning of an epidemic. Harry's family live a modest suburban life in Beach Town, on an island Southwest of UK",
                style: GoogleFonts.adamina(),
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: 250,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.menu_book_sharp),
                  Text("Read book"),
                  Container(
                    width: 1,
                    height: 30,
                    decoration: BoxDecoration(color: Colors.white),
                  ),
                  Icon(Icons.headphones),
                  Text("Headphones"),
                ],
              ),
            ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   children: [
            //     Text("Rating"),
            //     Text("pages"),
            //     Text("lan"),
            //     Text("Audio"),
            //   ],
            // ),
            // SizedBox(height: 15),
            // Padding(
            //   padding: const EdgeInsets.only(left: 20),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //     children: [Text("4.6"), Text("240"), Text("Eng"), Text("20 Hrs")],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
