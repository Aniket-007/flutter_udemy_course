import 'package:dice_game/dice_rollar.dart';
import 'package:flutter/material.dart';

// var startAlignment = Alignment.topLeft;
// var endAlignment = Alignment.bottomRight;

// class GradientContainer extends StatelessWidget {
//   const GradientContainer(this.color1, this.color2, this.color3,{super.key});

//   const GradientContainer.purple({super.key}) : color1 = Colors.amber, color2 = Colors.red,color3 = Colors.green;

//   final Color color1;
//   final Color color2;
//   final Color color3;

    


//   @override
//   Widget build(context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//              color1,
//              color2,
//              color3,
//           ],
//           begin: startAlignment,
//           end: endAlignment,
//         ),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             StyleText("Hello Aniket"),
//             StyleText("Hey Aniket")
//           ],
//         )
//       ),
//     );
//   }
// }


var startAlignment = Alignment.topLeft;
var endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key, required this.colors});

  final List<Color> colors;


  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRollar(),
      ),
    );
  }
}




