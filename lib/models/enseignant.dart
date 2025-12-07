import 'package:app1/models/personne.dart';

// Classe héritée de Personne
class Enseignant extends Personne {
  final String matiere;

  // super.prenom = envoie vers Personne()
  Enseignant({
    required super.prenom,
    required super.nom,
    required super.matricule,
    required this.matiere,
  });

  @override
  String getNom() => nom;

  @override
  String getPrenom() => prenom;
}
