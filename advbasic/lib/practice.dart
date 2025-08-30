

import 'package:flutter/material.dart';

class Practice extends StatefulWidget{

  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}


class _PracticeState extends State<Practice>{

  // bool isClicked = false;

  int count = 10; 
  
  late List<bool> isClicked;

  @override
  void initState() {
    isClicked = List.generate(count , (_)=>false);
    super.initState();
  }

   @override
  Widget build(context){
   return MaterialApp(
    
    home: Scaffold(
      appBar: AppBar(title: const Text("Practice"),
      centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: count,
        itemBuilder: (BuildContext context,int index){
        return  ListTile(
          leading: Image.asset("assets/images/quiz-logo.png", color:  Colors.amber,),
          title: const Text("Hello"),
          trailing: IconButton(onPressed: (){
            setState(() {
              isClicked[index] = !isClicked[index] ;
            });
            isClicked[index] ? ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You have liked this tile on the $index"))) : 
            ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text("You have disliked on the $index")));
          }, icon: Icon(isClicked[index] ? Icons.favorite : Icons.favorite_outline_outlined,
          color: isClicked[index] ? Colors.red: Colors.black)),
        );
      },
      )
    ));
  }
}