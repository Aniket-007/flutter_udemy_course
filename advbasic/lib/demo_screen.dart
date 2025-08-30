import 'package:flutter/material.dart';

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 54, 2, 63),
                Color.fromARGB(255, 228, 74, 255),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Instagram",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children:  List.generate(10, (index) => circularImage(35),)
                      ),
                    ),
                    ...List.generate(10, (index) => cardView(context))
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget likeButtons() {
  return const Padding(
    padding: EdgeInsets.only(left: 20.0),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.favorite),
        SizedBox(width: 20),
        Icon(Icons.comment),
        SizedBox(width: 20),
        Icon(Icons.share),
      ],
    ),
  );
}

Widget cardView(context) {
  return Column(
    children: [
      const SizedBox(height: 20),
      Container(
        height: 400,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: Colors.amber,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                circularImage(20),
                const Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Aniket",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      Text(
                        "Few Minute ago",
                        style: TextStyle(color: Color.fromARGB(150, 8, 0, 0)),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  color: Colors.grey[300],
                ),
                child: Image.asset(
                  "assets/images/quiz-logo.png",
                  color: const Color.fromARGB(255, 236, 118, 109),
                  fit: BoxFit.fitHeight, // or BoxFit.contain based on your need
                ),
              ),
            ),
            likeButtons(),
          ],
        ),
      ),
    ],
  );
}

Widget circularImage(double radius) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: radius,
            backgroundImage: const AssetImage("assets/images/quiz-logo.png"),
          ),
          radius == 35 ? const SizedBox(width: 90) : const SizedBox(width: 70),
        ],
      ),

      radius == 35
          ? const Text(
            "Aniket",
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.left,
          )
          : const SizedBox.shrink(),
    ],
  );
}
