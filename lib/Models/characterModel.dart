class CharacterModel {
  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final Origin origin;
  final Origin location;
  final String image;
  final List<String> episode;
  final String url;
  final String created;

  CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
    required this.created,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      name: json['name'] ?? '',
      status: json['status'] ?? '',
      species: json['species'] ?? '',
      gender: json['gender'] ?? '',
      origin: json['origin'] != null
          ? Origin.fromJson(Map<String, dynamic>.from(json['origin']))
          : Origin(name: null, url: null),
      location: json['location'] != null
          ? Origin.fromJson(Map<String, dynamic>.from(json['location']))
          : Origin(name: null, url: null),
      image: json['image'] ?? '',
      episode: json['episode'] != null
          ? List<String>.from(json['episode'].map((e) => e.toString()))
          : <String>[],
      url: json['url'] ?? '',
      created: json['created'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'gender': gender,
      'origin': origin.toJson(),
      'location': location.toJson(),
      'image': image,
      'episode': episode,
      'url': url,
      'created': created,
    };
  }
}

class Origin {
  String? name;
  String? url;

  Origin({this.name, this.url});

  factory Origin.fromJson(Map<String, dynamic> json) {
    return Origin(name: json['name']?.toString(), url: json['url']?.toString());
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'url': url};
  }
}
