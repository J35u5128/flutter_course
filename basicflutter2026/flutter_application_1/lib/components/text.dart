import 'package:flutter/material.dart';

class TextExample extends StatelessWidget {
  const TextExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(),
        Text("data"),
        Text("data", style: TextStyle(fontSize: 24)),
        Text("data", style: TextStyle(fontWeight: FontWeight.bold)),
        Text("data", style: TextStyle(fontStyle: FontStyle.italic)),
        Text("data", style: TextStyle(color: Colors.red, fontSize: 30)),
        Text(
          "data",
          style: TextStyle(
            color: Colors.red,
            fontSize: 30,
            backgroundColor: Colors.amber,
          ),
        ),
        Text(
          "data",
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontSize: 30,
            color: Colors.blue,
            decorationColor: Colors.blue,
          ),
        ),
        Text("data", style: TextStyle(letterSpacing: 9, fontSize: 30)),
        Text("data", style: TextStyle(letterSpacing: 9, fontSize: 30), maxLines: 2, overflow: TextOverflow.ellipsis,),
        Spacer(),
      ],
    );
  }
}
