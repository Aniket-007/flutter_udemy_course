import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IndiaFlag extends StatefulWidget {
  const IndiaFlag({super.key});

  @override
  State<IndiaFlag> createState() => _IndiaFlagState();
}

class _IndiaFlagState extends State<IndiaFlag> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6), // rotation speed
    )..repeat(); // infinite loop
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Orange stripe
              Container(height: 100, color: Colors.orange),
          
              // White stripe with rotating Ashoka Chakra
              Container(
                height: 100,
                color: Colors.white,
                child: Center(
                  child: RotationTransition(
                    turns: _controller,
                    child: Image.network(
                      "https://cdn.vectorstock.com/i/500p/16/29/ashoka-chakra-icon-vector-38361629.jpg",
                      height: 70,
                    ),
                  ),
                ),
              ),
          
              // Green stripe
              Container(height: 100, color: Colors.green),
      
              SizedBox(height: 40,),
      
              Text(
                "79th Independence day for India 🇮🇳",
                style: GoogleFonts.lato(
                  fontSize: 20,
                  color: Colors.black
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
