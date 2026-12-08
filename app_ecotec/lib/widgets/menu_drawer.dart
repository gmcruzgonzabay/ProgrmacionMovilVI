import 'package:app_ecotec/screens/profile_screen.dart';
import 'package:material_ui/material_ui.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: 
      ListView(

        padding: EdgeInsets.zero,
        children: [
          EncabezadoMenu(),


          ListTile(
            leading: Icon(Icons.home),
            title: Text("Inicio"),
            onTap: () {
              debugPrint("Presionó el boton Home");
            },
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Perfil"),
            onTap: () {
              debugPrint("Presionó el boton Perfilx de prueba");
              Navigator.push(context,
               MaterialPageRoute(
                builder: (_)=>ProfileScreen()
                )
                );
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Configuracion"),
            onTap: () {
              debugPrint("Presionó el boton Configuracion");
            },
          ), ListTile(
            leading: Icon(Icons.settings),
            title: Text("Configuracion"),
            onTap: () {
              debugPrint("Presionó el boton Configuracion");
            },
          ),
           ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text("Cerrar"),
            onTap: () {
              debugPrint("Presionó el boton Cerrar");
              Navigator.pop(context);
            },
          )

        ],

      
      ),
    
      
    );
 
 
 
  }
}

class EncabezadoMenu extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      
      decoration: BoxDecoration(color: Colors.blueAccent),
      child: Text("Menu Principal", 
    style: TextStyle(color: Colors.white,fontSize: 24),
    )
    );
  }
}