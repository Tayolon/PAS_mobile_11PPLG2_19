class TvShow {
  final int id;
  final String name;
  final String? imageMedium;
  final String? imageOriginal;
  final String? summary;
  final double? rating;

  TvShow({
    required this.id,
    required this.name,
    this.imageMedium,
    this.imageOriginal,
    this.summary,
    this.rating,
  });

  // SAFE FROMJSON
  factory TvShow.fromJson(Map<String, dynamic> json) {
    final imageData = json["image"];

    String? medium;
    String? original;

    if (imageData is Map) {
      medium = imageData["medium"]?.toString();
      original = imageData["original"]?.toString();
    } else if (imageData is String) {
      medium = imageData;
      original = imageData;
    }

    return TvShow(
      id: json["id"] is int
          ? json["id"]
          : int.tryParse(json["id"].toString()) ?? 0,

      name: json["name"]?.toString() ?? "No Name",
      imageMedium: medium,
      imageOriginal: original,
      summary: json["summary"]?.toString(),
      rating: json["rating"]?["average"] != null
          ? double.tryParse(json["rating"]["average"].toString())
          : null,
    );
  }

  // SAFE TOJSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "imageMedium": imageMedium,
      "imageOriginal": imageOriginal,
      "summary": summary,
      "rating": rating,
    };
  }
}
