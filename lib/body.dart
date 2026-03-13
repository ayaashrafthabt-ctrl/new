import 'package:flutter/material.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
            height: 115,
            width: 115,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/images/user.png'),
                ),
                SizedBox(
                  height: 46,
                  width: 46,
                )
              ],
            ))
      ],
    );
  }
}
