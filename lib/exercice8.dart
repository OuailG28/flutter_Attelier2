class Livre {
  String titre, auteur;
  int _pages = 200;

  static int totalLivres = 0;

  Livre(this.titre, this.auteur) {
    totalLivres++;
  }

  int get pages => _pages;

  void afficherInfos() {
    print("Titre: $titre, auteur: $auteur");
  }

  static void afficherTotal() {
    print("total livres : $totalLivres");
  }
}

class Roman extends Livre {
  String genre;

  Roman(String titre, String auteur, this.genre) : super(titre, auteur);

  void afficherRoman() {
    print("titre: $titre, auteur: $auteur, genre: $genre");
  }
}

void main() {
  var l1 = Livre("1984", "george orwell");
  var r1 = Roman("sherlock holmes", "arthur conan doyle", "policier");
  var r2 = Roman("it", "stephen king", "horreur");

  l1.afficherInfos();
  r1.afficherRoman();
  r2.afficherRoman();

  Livre.afficherTotal();
}
