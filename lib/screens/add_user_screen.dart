import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';


class AddUserScreen extends StatefulWidget {
  final ApiService api;
  const AddUserScreen(this.api);
  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  bool _loading = false;

  Future<void> _submit() async {
    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty) return;
    setState(() => _loading = true);
    try {
      final user = User(id: 0, login: _nameCtrl.text,
          url: _emailCtrl.text, followers_url: '', following_url: '');
      await widget.api.createUser(user);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Utilisateur créé !'), backgroundColor:
          Colors.green));
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e'), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ajouter un utilisateur')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _nameCtrl,
              decoration: InputDecoration(labelText: 'Nom', border:
              OutlineInputBorder())),
          SizedBox(height: 16),
          TextField(controller: _emailCtrl,
              decoration: InputDecoration(labelText: 'Email', border:
              OutlineInputBorder())),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading ? null : _submit,
            style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity,
                50)),
            child: _loading ? CircularProgressIndicator() : Text('Créer'),
          )
        ]),
      ),
    );
  }
}