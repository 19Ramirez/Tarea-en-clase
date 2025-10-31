import 'package:flutter/material.dart';
import 'pantallainicio.dart';
import 'perfil.dart';
import 'siguiente.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Francisco Ramirez"),
            accountEmail: Text("fea.ramirez@yavirac.edu.ec"),
            currentAccountPicture: CircleAvatar(
              child: ClipOval(child: Image.asset("images/logos.png")),
            ),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 180, 23, 23),
              image: DecorationImage(
                image: AssetImage("images/dodge.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home_filled, color: Colors.blue),
            title: Text("Inicio"),
            onTap: () {
              Navigator.pop(context); 
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PantallaInicio()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.person, color: Colors.green),
            title: Text("Perfil"),
            onTap: () {
              Navigator.pop(context); 
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PantallaPerfil()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.notification_add, color: Colors.orange),
            title: Text("Notificacion"),
            onTap: () => print("Notificaciones"),
          ),
          ListTile(
            leading: Icon(Icons.arrow_forward, color: Colors.purple),
            title: Text("Siguiente"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PantallaSiguiente()),
              );
            },
          ),
          ExpansionTile(
            leading: Icon(Icons.settings, color: Colors.grey),
            title: Text("Ajuste"),
            children: [
              ListTile(
                leading: Icon(Icons.account_circle),
                title: Text("Ajuste de cuenta"),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.notifications),
                title: Text("Ajuste de Notificaciones"),
                onTap: () {},
              ),
            ],
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.exit_to_app, color: Colors.red),
            title: Text("Cerrar Sesion"),
            onTap: () {
              Navigator.pop(context);
              print("Sesión cerrada");
            },
          ),
        ],
      ),
    );
  }
}
