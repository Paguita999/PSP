import 'package:comarques_gui/domain/entities/provincia.dart';

class ProvinciaMapper {
  static Provincia fromJson(Map<String, dynamic> json) {
    return Provincia(
      nom: json["provincia"],
      imatge: json["img"],
    );
  }
}
