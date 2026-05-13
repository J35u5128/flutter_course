import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';
import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:superhero_app/data/repository.dart';
import 'package:superhero_app/screens/superhero_detail_screen.dart';

class SuperheroSearchScreen extends StatefulWidget {
  const SuperheroSearchScreen({super.key});

  @override
  State<SuperheroSearchScreen> createState() => _SuperheroSearchScreenState();
}

class _SuperheroSearchScreenState extends State<SuperheroSearchScreen> {
  Future<SuperheroResponse?>? _superheroInfo;
  Repository repository = Repository();
  bool isTextFieldEmpty = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Superhero Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Search for a superhero',
                prefixIcon: Icon(Icons.search),
              ),
              onSubmitted: (value) {
                setState(() {
                  isTextFieldEmpty = value.isEmpty;
                  _superheroInfo = repository.fetchSuperhero(value);
                });
              },
            ),
          ),
          bodyList(isTextFieldEmpty),
        ],
      ),
    );
  }

  FutureBuilder<SuperheroResponse?> bodyList(bool isTextFieldEmpty) {
    return FutureBuilder<SuperheroResponse?>(
          future: _superheroInfo,
          builder: (context, snapshot) {
            if (isTextFieldEmpty) {
              return const Text('Please enter a superhero name to search');
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (snapshot.hasData) {
              var superheroList = snapshot.data?.result;
              return Expanded(
                child: ListView.builder(
                  itemCount: superheroList?.length ?? 0,
                  itemBuilder: (context, index) {
                    if (superheroList != null) {
                      return itemSuperhero(superheroList[index]);
                    } else {
                      return const Text('No superheroes found');
                    }
                  },
                ),
              );
            } else {
              return const Text('No data');
            }
          },
        );
  }

  Padding itemSuperhero(SuperheroDetailResponse item) => Padding(
    padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
    child: GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => SuperheroDetailScreen(superheroDetail: item)));
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(item.url, height: 100, width: 100, fit: BoxFit.cover, alignment: Alignment(0, -0.6),),
            ),
            Text(item.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w300, color: Colors.black),),
          ],
        ),
      ),
    ),
  );
}
