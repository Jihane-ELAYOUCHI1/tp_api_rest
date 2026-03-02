import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService {
  static const _base = 'https://api.github.com';

  Future<List<User>> getUsers() async {
    final res = await http.get(Uri.parse('$_base/users'));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((u) => User.fromJson(u)).toList();
    }
    throw Exception('Erreur ${res.statusCode}');
  }

  Future<User> getUserById(int id) async {
    final res = await http.get(Uri.parse('$_base/users/$id'));
    if (res.statusCode == 200) return User.fromJson(jsonDecode(res.body));
    throw Exception('Utilisateur non trouvé');
  }

  Future<User> createUser(User user) async {
    final res = await http.post(
      Uri.parse('$_base/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );
    if (res.statusCode == 201) return User.fromJson(jsonDecode(res.body));
    throw Exception('Création échouée');
  }
}