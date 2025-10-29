// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class RequestSignUp {
  final String? name;
  final String? description;
  final String? birthday;
  final String? sex;
  RequestSignUp({
    this.name,
    this.description,
    this.birthday,
    this.sex,
  });

  RequestSignUp copyWith({
    String? name,
    String? description,
    String? birthday,
    String? sex,
  }) {
    return RequestSignUp(
      name: name ?? this.name,
      description: description ?? this.description,
      birthday: birthday ?? this.birthday,
      sex: sex ?? this.sex,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'description': description,
      'birthday': birthday,
      'sex': sex,
    };
  }

  factory RequestSignUp.fromMap(Map<String, dynamic> map) {
    return RequestSignUp(
      name: map['name'] != null ? map['name'] as String : null,
      description:
          map['description'] != null ? map['description'] as String : null,
      birthday: map['birthday'] != null ? map['birthday'] as String : null,
      sex: map['sex'] != null ? map['sex'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory RequestSignUp.fromJson(String source) =>
      RequestSignUp.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'RequestSignUp(name: $name, description: $description, birthday: $birthday, sex: $sex)';
  }

  @override
  bool operator ==(covariant RequestSignUp other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.description == description &&
        other.birthday == birthday &&
        other.sex == sex;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        description.hashCode ^
        birthday.hashCode ^
        sex.hashCode;
  }
}
