import 'package:flutter/material.dart';
import 'package:flutter_3_riverpod/paginas/home_page.dart';
import 'package:flutter_3_riverpod/paginas/setting_page.dart';
import 'package:flutter_3_riverpod/paginas/selection_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class MyInicio extends ConsumerStatefulWidget {
  const MyInicio({super.key});

  @override
  ConsumerState<MyInicio> createState() => _MyInicioState();
}

class _MyInicioState extends ConsumerState<MyInicio> {
  int idx = 0;
  
  final List<Widget> pages = const [
    HomePage(),
    Configuraciones(),
    Selecciones(),
    //aumetnar aqui una estrella - selecciones, tambien aumentar en paginas
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod Example')),
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: idx,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Selecciones'),
          
          //aumentar aqui una estrella
        ],
        onTap: (value) => setState(() => idx = value),
      ),
    );
  }
}