import 'dart:convert';
import 'package:http/http.dart' as http;

// Classe statique pour les appels API
class ApiServices {
  static dynamic getData(String url) async {
    try {
      // Await obligatoire : requête potentiellement longue
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // jsonDecode = conversion texte JSON -> Map / List
        return jsonDecode(response.body);
      } else {
        throw ("Code : ${response.statusCode} Raison : ${response.reasonPhrase}");
      }
    } catch (e, stackTrace) {
      print("ERREUR API : $e \nTRACE : $stackTrace");
    }
  }
}
