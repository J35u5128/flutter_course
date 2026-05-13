import 'package:flutter/material.dart';

class ImageExample extends StatelessWidget {
  const ImageExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(),
        Image.network("https://avatars.githubusercontent.com/u/184930169?v=4", fit: BoxFit.fill),
        Spacer(),
        Image.asset("assets/images/images.jpg", fit: BoxFit.fill),
        Spacer(),
      ],
    );
  }
}