import 'package:flutter/material.dart';
import 'package:t6_santy/widgets/gridview.dart';
import 'package:t6_santy/widgets/listview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Katalog Produk'),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 187, 213, 226),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'ListView'),
              Tab(icon: Icon(Icons.grid_on), text: 'GridView'),
            ],
          ),
        ),
        body: TabBarView(children: [buildListView(), buildGridview()]),
      ),
    );
  }
}
