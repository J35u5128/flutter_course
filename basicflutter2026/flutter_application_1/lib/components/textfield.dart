import 'package:flutter/material.dart';

class TextfieldExample extends StatelessWidget {
  const TextfieldExample({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: 60),
        TextField(),
        TextField(),
        SizedBox(height: 32),
        TextField(
          decoration: InputDecoration(
            hintText: "introduce tu mail",
            border: OutlineInputBorder(),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8.0),
          child: TextField(
            maxLines: 3,
            maxLength: 20,
            decoration: InputDecoration(
              hintText: "Pon el mail",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        SizedBox(height: 32),
      ],
    );
  }
}
