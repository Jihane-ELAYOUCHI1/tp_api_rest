import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import 'user_detail_screen.dart';
import 'add_user_screen.dart';

class UsersListScreen extends StatefulWidget {
  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen> {
  final _api = ApiService();
  List<User> _users = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final users = await _api.getUsers();
      setState(() { _users = users; _loading = false; });
    } catch (e) {
      setState(() { _error = e.toString(); _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Utilisateurs (${_users.length})')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context,
              MaterialPageRoute(builder: (_) => AddUserScreen(_api)));
          _load(); // Rafraîchir la liste
        },
        child: Icon(Icons.add),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(Icons.error, color: Colors.red, size: 48),
          Text(_error!), ElevatedButton(onPressed: _load, child:
          Text('Réessayer'))],))
          : RefreshIndicator(
        onRefresh: _load,
        child: ListView.builder(
          itemCount: _users.length,
          itemBuilder: (ctx, i) {
            final u = _users[i];
            return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
            leading: CircleAvatar(
            child: Text(u.login[0], style: TextStyle(color:
            Colors.white)),
            backgroundColor: Colors.blue,
            ),
            title: Text(u.login, style: TextStyle(fontWeight:
            FontWeight.bold)),
            subtitle: Text(u.url),
            trailing: Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context,
            MaterialPageRoute(
            builder: (_) => UserDetailScreen(user: u))),
            ),
            );
          },
        ),
      ),
    );
  }
}