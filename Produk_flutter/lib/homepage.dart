import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class hompage extends StatefulWidget {
  const hompage({super.key});

  @override
  State<hompage> createState() => _hompageState();
}

class _hompageState extends State<hompage> {
  List _listproduk = [];
  Future _getdata() async {
    try {
      final Response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/produk'),
      );
      if (Response.statusCode == 200) {
        // print(Response.body);
        final data = jsonDecode(Response.body);
        setState(() {
          _listproduk = data;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    _getdata();
    // print(_listproduk);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: _listproduk.length,
        itemBuilder: ((context, index) {
          return Card(
            child: ListTile(
              leading: ConstrainedBox(
                constraints: BoxConstraints(
                  // minWidth: 44,
                  // minHeight: 44,
                  maxWidth: 100,
                  maxHeight: 100,
                ),
                child: Image.network(
                  'https://cdn11.bigcommerce.com/s-9yct61arm5/images/stencil/1280x1280/products/199552/197967/Avengers-EndGame-Iron-Man-Marvel-Comics-The-Avengers-Avengers-Endgame2-APC001__75424.1673457506.jpg?c=1',
                ),
              ),
              title: Text(
                style: TextStyle(fontSize: 20, color: Colors.blue),
                _listproduk[index]['nama_produk'],
              ),
              subtitle: Text('Rp. ' + _listproduk[index]['harga']),
            ),
          );
        }),
      ),
    );
  }
}
