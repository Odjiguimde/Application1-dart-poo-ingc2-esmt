import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiants.dart';
import 'package:app1/models/services/api_services.dart';

void main() async {
  print("=" * 100);
  print("TEST ÉTUDIANT");

  Etudiant e = Etudiant(
    matricule: 300,
    prenom: "Ibrahima",
    note: 18.4,
    nom: "Gueye",
  );

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026; // utilisation de const comme dans tes notes
  print("L'année est: $annee");

  print("-" * 100);
  print("Moyenne initiale: ${e.moyenne}");

  e.moyenne = 19.5;
  print("Moyenne après modification valide: ${e.moyenne}");

  e.moyenne = 25.0; // testons un setter invalide pour moyenne

  print(e.toString());

  // -------------------------------
  // MAP D'ÉTUDIANT (selon tes notes)
  //permettant d'avoir une structiure clé - valeur
  // -------------------------------
  Map<String, dynamic> etudiant = {
    "prenom": "Abdoul Razak",
    "nom": "ISSAKA",
    "matricule": 5600,
    "note": 18.75,
  };

  print("-" * 100);
  print("Affichage du map");
  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    matricule: 5000,
    prenom: "Oumaro Titans",
    note: 17.0,
    nom: "Djiguimde",
  );
  print(e2);

  print("|" * 100);
  print("La méthode FROM MAP"); //Pour afficher tout les infos en un seul bloc

  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 19.5;
  print(e3);

  // -------------------------------
  // CREATION D'UNE LISTE D'ÉTUDIANTS
  // -------------------------------
  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Abdoul Razak",
      "nom": "ISSAKA",
      "matricule": 5600,
      "note": 18.75,
    },
    {"prenom": "Wadoud", "nom": "Traoré", "matricule": 560, "note": 20},
  ];

  print("|" * 100);
  print("UTILISATION DE FOREACH"); //Pour l'affichage

  etudiants.forEach((et) {
    print(Etudiant.fromMap(et).toString());
  });

  print("|" * 100);
  print("UTILISATION DE FOR IN"); //Pour l'affichage

  for (var et in etudiants) {
    print(Etudiant.fromMap(et).toString());
  }

  // -------------------------------
  // UTILISATION D'API
  // -------------------------------
  print("=" * 100);
  print("TEST API");

  final result = await ApiServices.getData(
    "https://jsonplaceholder.typicode.com/users",
  );

  if (result != null) {
    List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

    print("|-" * 100);

    for (var e in value) {
      print("${e["name"]} ${e["username"]} ${e["email"]}");
    }
  }

  // -------------------------------
  // Enseignant (héritage)
  // -------------------------------
  Enseignant en = Enseignant(
    matiere: "IA",
    prenom: "Moustapha",
    nom: "Der",
    matricule: 3800,
  );

  print("-" * 100);
  print("${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");
}
