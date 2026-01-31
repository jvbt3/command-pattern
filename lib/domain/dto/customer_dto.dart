import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class CustomerDto {
  final String? id;
  final String name;
  final String secondName;
  final String email;
  CustomerDto({
    required this.id,
    required this.name,
    required this.secondName,
    required this.email,
  });

  CustomerDto.empty() : id = '', name = '', secondName = '', email = '';

  CustomerDto copyWith({
    String? id,
    String? name,
    String? secondName,
    String? email,
  }) {
    return CustomerDto(
      id: id ?? this.id,
      name: name ?? this.name,
      secondName: secondName ?? this.secondName,
      email: email ?? this.email,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secondName': secondName,
      'email': email,
    };
  }

  factory CustomerDto.fromMap(Map<String, dynamic> map) {
    return CustomerDto(
      id: map['_id'] as String,
      name: map['name'] as String,
      secondName: map['secondName'] as String,
      email: map['email'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CustomerDto.fromJson(String source) =>
      CustomerDto.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CustomerDto(_id: $id, name: $name, secondName: $secondName, email: $email)';
  }

  @override
  bool operator ==(covariant CustomerDto other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.secondName == secondName &&
        other.email == email;
  }

  @override
  int get hashCode {
    return id.hashCode ^ name.hashCode ^ secondName.hashCode ^ email.hashCode;
  }
}
