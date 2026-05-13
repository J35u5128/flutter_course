import 'package:flutter/material.dart';
import 'package:superhero_app/data/model/superhero_detail_response.dart';

class SuperheroDetailScreen extends StatelessWidget {
  final SuperheroDetailResponse superheroDetail;
  const SuperheroDetailScreen({super.key, required this.superheroDetail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Superhero {{ ${superheroDetail.name} }}"),
      ),
      body: Column(
        children: [
          Image.network(superheroDetail.url,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment(0, -0.6)),
          Text(
            superheroDetail.name,
            style: TextStyle(fontSize: 28),
          ),
          Text(
            superheroDetail.realName,
            style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
          ),
          SizedBox(
            width: double.infinity,
            height: 130,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                        height:
                            double.parse(superheroDetail.powerstatsResponse.power),
                        width: 20,
                        color: Colors.red),
                    Text("Power")
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                        height:
                            double.parse(superheroDetail.powerstatsResponse.strength),
                        width: 20,
                        color: Colors.grey),
                    Text("strength")
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                        height: double.parse(
                            superheroDetail.powerstatsResponse.intelligence),
                        width: 20,
                        color: Colors.blue),
                    Text("Intelligence")
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                        height:
                            double.parse(superheroDetail.powerstatsResponse.power),
                        width: 20,
                        color: Colors.amberAccent),
                    Text("Power")
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                        height: double.parse(
                            superheroDetail.powerstatsResponse.durability),
                        width: 20,
                        color: Colors.deepOrange),
                    Text("Durability")
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                        height:
                            double.parse(superheroDetail.powerstatsResponse.combat),
                        width: 20,
                        color: Colors.black),
                    Text("Combat")
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

