class Patch {
  String? _small;
  String? _large;

  // Use the required keyword to indicate that the parameters must not be null
  Patch({required String? small, required String? large})
    : _small = small, // Initialize using the initializer list
      _large = large; // Initialize using the initializer list

  String? get small => _small;
  set small(String? small) => _small = small;
  String? get large => _large;
  set large(String? large) => _large = large;

  Patch.fromJson(Map<String, dynamic> json)
    : _small = json['small'],
      _large = json['large'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['small'] = _small;
    data['large'] = _large;
    return data;
  }
}
