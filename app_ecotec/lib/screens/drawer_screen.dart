
import 'package:app_ecotec/widgets/menu_drawer.dart';
import 'package:material_ui/material_ui.dart';

class DrawerScreen extends StatelessWidget {
   
const DrawerScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("Pantalla de Drawer"),),
      drawer: MenuDrawer(),
      body: Center(
         child: Text('DrawerScreen'),
      ),
    );
  }
}