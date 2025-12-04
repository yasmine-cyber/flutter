class Article {
  int code;
  String libelle;
  int quantite;
  bool livrable;

  Article({
    required this.code,
    required this.libelle,
    required this.quantite,
    this.livrable = false,
  });

  @override
  String toString() {
    return 'Article(code: $code, libelle: $libelle, quantite: $quantite, livrable: $livrable)';
  }
}
