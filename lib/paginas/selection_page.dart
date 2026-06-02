import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_3_riverpod/modelo/product.dart';
import 'package:flutter_3_riverpod/provider/favorites_provider.dart';

class Selecciones extends ConsumerWidget {
  const Selecciones({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Selecciones'),
        actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: () {
            ref.read(favoritesProvider.notifier).clear();
          },
          ),
      ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child:
        
        //GridviewB
          // GridView.builder(
          //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          //           crossAxisCount: 2,
          //         ),
          //         itemCount: 2, //columna
          //         shrinkWrap: true, //acoplar
          //         physics: ScrollPhysics(), 
          //         itemBuilder: (BuildContext context, int index) { //mas importante, es como un for, se corre cada vez
          //           return Container(); //dentro de container, se pone el nombre, foto, id.....
          //         },
          //       )
        
        GridView.builder(
          itemCount: allProducts.length, //celdas
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount( //define el grid
            crossAxisCount: 2, //2 columnas
            crossAxisSpacing: 12, //separaciones
            mainAxisSpacing: 12,
            childAspectRatio: 0.8, //tamano alto/ancho del "card"
          ),
          itemBuilder: (context, index) { //construye cada celda
            final product = allProducts[index];
            final isFav = favorites.contains(product.id);

            return Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    //imagenes
                    SizedBox(
                      height: 35,
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      product.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis, //... si es largo el texto
                      textAlign: TextAlign.center,
                    ),
                    Text("USD ${product.price}"),
                    Text(
                      "ID: ${product.id}",
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 6),
                    //me gusta
                    IconButton(
                      onPressed: () {
                        ref
                            .read(favoritesProvider.notifier)
                            .toggleFavorite(product.id);
                      },
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border, //condición ? valorSiTrue : valorSiFalse / if -else
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
