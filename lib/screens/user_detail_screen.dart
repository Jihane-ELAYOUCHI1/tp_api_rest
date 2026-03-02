import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;
  const UserDetailScreen({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.login)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: CircleAvatar(radius: 50,
                child: Text(user.login[0], style: TextStyle(fontSize: 40, color:
                Colors.white)),
                backgroundColor: Colors.blue)),
            SizedBox(height: 24),
            _infoTile(Icons.person, 'Nom', user.login),
            _infoTile(Icons.email, 'Email', user.url),
            _infoTile(Icons.phone, 'Téléphone', user.following_url),
            _infoTile(Icons.web, 'Site web', user.followers_url),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),

    );
  }
}