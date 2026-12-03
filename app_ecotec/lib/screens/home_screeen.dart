import 'package:material_ui/material_ui.dart';

class HomeScreeen extends StatelessWidget {
  const HomeScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Imagenes"),
        shadowColor: const Color.fromARGB(255, 195, 184, 83),
        elevation: 5,
        backgroundColor: const Color.fromARGB(255, 185, 168, 34),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(child: Text('Pantalla de Inicio')),
            Center(child: Text('Pantalla de Inicio')),
            Center(child: Text('Pantalla de Inicio')),
        
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(40),
              child: Image.asset(
                'asset/ecotec.jpeg',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
                opacity: AlwaysStoppedAnimation<double>(1),
                filterQuality: FilterQuality.high,
                semanticLabel: 'Imagen Ecotec',
              ),
            ),
                FadeInImage.assetNetwork(
                placeholder: 'asset/placeholder.jpeg', 
                width: 200,
                height: 300,
                image: 'https://picsum.photos/200/300',
                fit: BoxFit.cover,),
           SizedBox(height: 40,),
            ClipRRect(
               borderRadius: BorderRadiusGeometry.circular(20),
              child: 
              Image.network('https://picsum.photos/200/300',fit: BoxFit.cover,)),
            SizedBox(height: 40,),
            Image.network('https://picsum.photos/200/300'),
             SizedBox(height: 40,),
            Image.network('https://picsum.photos/200/300'),
             SizedBox(height: 40,),

          




            
          ], //fin de Column
        ),
      ),
    );
  }
}

//Revisar widget Row, Column, Container
