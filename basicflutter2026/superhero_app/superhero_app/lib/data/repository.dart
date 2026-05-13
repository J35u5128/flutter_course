import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:superhero_app/data/model/superhero_response.dart';

class Repository {
  Future<SuperheroResponse> fetchSuperhero(String name) async {
    final response = await http.get(Uri.parse('https://superheroapi.com/api/f19f7e0291ad8f13fcc002f89227f8b4/search/$name'));
    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(decodedJson);
      return superheroResponse;
    } else {
      throw Exception('Failed to load superhero');
    }
  }
}