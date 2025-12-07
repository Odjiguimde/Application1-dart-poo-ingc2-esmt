class Etudiant {
  // late = valeur obligatoirement fournie avant utilisation
  late String prenom;
  late String nom;
  late int matricule;
  late double _moyenne; // private via _
  late double note;

  // Constructeur avec arguments nommés
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  }) {
    // Comme dans ta prise de notes : on initialise _moyenne = note
    _moyenne = note;
  }

  // Getter = accès sécurisé
  double get moyenne => _moyenne;

  // Setter = contrôle des valeurs
  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("La moyenne doit être entre 0 et 20");
    }
  }

  // Affichage formaté (principe de toString étudié dans ta prise de notes)
  @override
  String toString() {
    return "Matricule : $matricule | $prenom $nom | moyenne : $moyenne (note: $note)";
  }

  // fromMap = construction automatique, comme tu l’avais noté
  static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"].toDouble(), // conversion obligatoire
    );
  }
}
