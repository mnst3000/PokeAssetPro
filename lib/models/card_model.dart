class CardModel {
  String cardName;
  String series;
  String rarity;
  int quantity;
  int purchasePrice;
  String memo;

  CardModel({
    required this.cardName,
    required this.series,
    required this.rarity,
    required this.quantity,
    required this.purchasePrice,
    required this.memo,
  });
}