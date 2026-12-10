class Institute {
  final int id;
  final String name;

  Institute({
    required this.id,
    required this.name,
  });

  factory Institute.fromJson(Map<String, dynamic> json) {
    return Institute(
      id: json['id'] ?? 0,
      name: json['display_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'display_name': name,
    };
  }
}
