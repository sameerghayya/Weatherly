import 'dart:convert';

import 'package:http/http.dart' as http;

class Weatherservice {
  final String key = 'c5def6e880e4d719516b75f5ba4679a7';

  Future<Map<String, dynamic>> getCoordinates(String city) async {
    final cityurl =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$key&units=metric';

    final cityresponse = await http.get(Uri.parse(cityurl));
    if (cityresponse.statusCode == 200) {
      final data = jsonDecode(cityresponse.body);
      print(data);

      return data;
    } else {
      throw Exception('Failed to get coordinates');
    }
  }
}
