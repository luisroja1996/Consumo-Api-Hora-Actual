import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Lista de datos de ejemplo (mock data)
  final List<UserModel> _users = [
    UserModel(name: "Luis", edad: 15, category: "Menor de edad"),
    UserModel(name: "Andres", edad: 25, category: "Mayor de edad"),
    UserModel(name: "Sofía", edad: 30, category: "Mayor de edad"),
    UserModel(name: "Pedro", edad: 12, category: "Menor de edad"),
    UserModel(name: "Ana", edad: 45, category: "Mayor de edad"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        
        child: _getUsersList(),
      ),
    );
  }

  // Método que devuelve el ListView
  Widget _getUsersList() {
    
    return ListView.builder(
      // item count nos dice cuántos elementos tiene la lista
      itemCount: _users.length,
      // itemBuilder construye cada elemento de la lista
      itemBuilder: (BuildContext context, int index) {
        final user = _users[index];
        return Center(child: userWidget(user: user));
      },
    );
  }
}

class userWidget extends StatelessWidget {
  const userWidget({
    super.key,
    required this.user,
  });

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
      children: <Widget>[
        Text('Nombre: ${user.name}'),
        Text('Edad: ${user.edad}'),
        Text('Categoria: ${user.category}'),
      ],
    ),
    );
  }
}