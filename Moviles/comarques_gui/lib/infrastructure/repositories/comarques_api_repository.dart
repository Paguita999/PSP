import 'dart:convert';
import 'package:comarques_gui/domain/entities/comarca.dart';
import 'package:comarques_gui/domain/entities/comarca_simple.dart';
import 'package:comarques_gui/domain/entities/provincia.dart';
import 'package:comarques_gui/infrastructure/mappers/comarca_mapper.dart';
import 'package:comarques_gui/infrastructure/mappers/comarca_simple_mapper.dart';
import 'package:comarques_gui/infrastructure/mappers/provincia_mapper.dart';
import 'package:http/http.dart' as http;
import 'package:comarques_gui/domain/repositories/comarques_repositori.dart';

// Implementació del repositori, és on fem les consultes reals a les fonts de dades
class ComarquesApiRepository implements ComarquesRepository {
  final http.Client _client;
  final String _baseUrl;

  ComarquesApiRepository(this._client, this._baseUrl);

  @override
  Future<List<ComarcaSimple>> getComarques(String provincia) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/comarquesAmbImatge/$provincia'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => ComarcaSimpleMapper.fromJson(json)).toList();
    } else {
      throw Exception('Error carregant comarques');
    }
  }

  @override
  Future<Comarca?> infoComarca(String comarca) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/infoComarca/$comarca'),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return ComarcaeMapper.fromJson(jsonData);
    } else {
      throw Exception('Failed to load comarca info');
    }
  }

  @override
  Future<List<Provincia>> obtenirProvincies() async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/provincies'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList
          .map((json) => ProvinciaMapper.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load provincies');
    }
  }
}