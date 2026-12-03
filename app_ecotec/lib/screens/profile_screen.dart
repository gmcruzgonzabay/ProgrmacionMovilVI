
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
   
const ProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("Perfil de Usuario"),),
      body: Center(
         child: Text('ProfileScreen'),
      ),
    );
  }
}