import 'dart:convert';
import 'package:flutter_application_1/models/Time_model.dart';
import 'package:http/http.dart' as http;

class TimeService {
  static const String apiUrl = 'https://timeapi.io/api/time/current/zone?timeZone=Europe%2FAmsterdam';

  Future<TimeModel> fetchTime() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      // Si la llamada al servidor fue exitosa (código 200 OK)
      // Parsea el JSON
      return TimeModel.fromJson(jsonDecode(response.body));
    } else {
      // Si la llamada no fue exitosa (otros códigos de estado)
      throw Exception('Failed to load time from API');
    }
  }
}