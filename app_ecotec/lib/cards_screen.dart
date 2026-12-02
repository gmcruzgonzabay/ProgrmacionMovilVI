import 'package:material_ui/material_ui.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cards"), elevation: 10),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 20),
          Card(
            elevation: 5,
            color: Colors.tealAccent,
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            child: Column(
              children: [
                Image.network(
                  'https://picsum.photos/300/200',
                  width: double.infinity,
                  height: 100,
                  fit: BoxFit.cover,
                ),

                Padding(
                  padding: const EdgeInsets.all(40),
                  child: Text("Mi Primera Tarjeta"),
                ),
              ],
            ),
          ),

          Card(
            margin: EdgeInsets.all(20),
            child: ListTile(
              leading: Icon(Icons.person), // Permite agregar iconos en una card
              title: Text('Sistemas Inteligentes'), // El titulo de la card
              subtitle: Text('Estudiante Universitario'), // Subtitulos de la card
              trailing: Icon(Icons.arrow_forward_sharp),
            ),
          ),
        ],
      ),
    );
  }
}
