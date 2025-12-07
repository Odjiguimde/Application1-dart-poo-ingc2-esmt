// Classe abstraite de base, comme dans ta prise de notes
// Elle définit les attributs communs et les signatures des méthodes.
abstract class Personne {
  final String prenom; // final = valeur fixe après construction
  final String nom;
  final int matricule;

  // Constructeur avec arguments nommés ({}), comme expliqué
  Personne({required this.prenom, required this.nom, required this.matricule});

  // Méthodes abstraites à redéfinir dans les classes enfants
  String getPrenom();
  String getNom();
}
