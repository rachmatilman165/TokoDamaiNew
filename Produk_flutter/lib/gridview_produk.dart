import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:crypto/crypto.dart';
import 'package:tampil_produk/coba.dart';
import 'package:tampil_produk/screenAkun.dart';
import 'package:tampil_produk/tampil_gambar.dart';
import 'package:shared_preferences/shared_preferences.dart';

class gvp extends StatefulWidget {
  const gvp({super.key});

  @override
  State<gvp> createState() => _hompageState();
}

class _hompageState extends State<gvp> {
  List _listproduk = [];
  List<int> myArray = [10, 20, 30, 40, 50];
  String usernames = '';

  int _selectedTabindex = 1;

  void _onbarTapped(int index) {
    setState(() {
      _selectedTabindex = index;
    });
    // if (index == 2) {
    //   Navigator.push(
    //     context,
    //     MaterialPageRoute(builder: (context) => SecondScreen()),
    //   );
    // }
  }

  Future _getdata() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      bool? isLoggedIn = prefs.getBool('isLoggedIn');
      String? Ussername = prefs.getString('savedUsername');
      final Response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/produk'),
      );
      if (Response.statusCode == 200) {
        // print(Response.body);
        final data = jsonDecode(Response.body);
        setState(() {
          _listproduk = data;
          usernames = Ussername.toString();
          // ================================================
          // print("aaa $_listproduk");
          // String yuu = "tess123";
          // String yuu = "coba123";
          // String hashedData = hashSHA256(yuu);
          // print("Data asli: $yuu");
          // print("Data ter-hash (SHA256): $hashedData");

          // bool _isILike;
          // // var contain = _listproduk.where(
          // //   (element) => element['kode_produk'] == hashedData,
          // var contain = _listproduk.where(
          //   (element) => element['password'] == hashedData,
          // );
          // List uyee = contain.toList();
          // if (contain.isEmpty) {
          //   _isILike = false;
          // } else {
          //   _isILike = true;
          // }
          // print(_isILike);
          // // print(contain);
          // print(uyee[0]['username']);

          // ================================================
        });
      }
    } catch (e) {
      print(e);
    }
  }

  String hashSHA256(String input) {
    final bytes = utf8.encode(input); // Data input diubah menjadi byte array
    final digest = sha256.convert(bytes); // Menghasilkan hash SHA256
    return digest.toString(); // Mengembalikan hash sebagai string
  }

  @override
  void initState() {
    _getdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final _BottomNavbarItemi = <BottomNavigationBarItem>[
      const BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
      const BottomNavigationBarItem(
        label: 'Produk',
        icon: Icon(Icons.food_bank),
      ),
      const BottomNavigationBarItem(label: 'Akun', icon: Icon(Icons.people)),
    ];

    final _bottomNavBar = BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.blue,
      items: _BottomNavbarItemi,
      currentIndex: _selectedTabindex,
      unselectedItemColor: Colors.white54,
      selectedItemColor: Colors.white,
      onTap: _onbarTapped,
    );

    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp.',
      decimalDigits: 2,
    );

    //Cara format
    //String formattedCurrency = currencyFormatter.format(124567.00);

    sph(harga) {
      String ajin = currencyFormatter.format(harga);

      return ajin;
    }

    final uai = GridView.builder(
      padding: EdgeInsets.all(8),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 250,
      ),

      itemCount: _listproduk.length,
      itemBuilder: (context, index) {
        // for local hosting kedetek int
        int ajine = _listproduk[index]['harga'];

        // for internet hosting kedetek sebagai string
        // int ajine = int.parse(_listproduk[index]['harga']);

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(1.0),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
            // gradient: LinearGradient(
            //   colors: [
            //     const Color.fromARGB(255, 234, 235, 235),
            //     const Color.fromARGB(255, 184, 182, 182),
            //   ],
            //   begin: Alignment.topLeft,
            //   end: Alignment.bottomRight,
            // ),
          ),
          child: (Column(
            children: [
              Container(
                padding: const EdgeInsets.all(9.0),
                child: Image.network(
                  _listproduk[index]['url'],
                  // 'https://mcgrocer.com/cdn/shop/files/coca-cola-original-taste-1-5l-40811305828590.jpg?v=1738293172',
                  height: 150,
                  width: 150,
                ),
              ),
              Text(
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                _listproduk[index]['nama_produk'],
              ),
              // Text(usernames),
              Text(sph(ajine).toString()),
              Text('Stok : ' + _listproduk[index]['stok'].toString()),
            ],
          )),
        );
      },
    );

    final sambutan = Center(
      child: Image.asset(
        'assets/images/home.png',
        width: 400,
        height: 400,
        fit: BoxFit
            .cover, // Opsi untuk mengatur bagaimana gambar cocok dengan ukurannya
      ),
    );

    final cobain = Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: Text('kembali'),
      ),
    );

    final _listHalaman = <Widget>[sambutan, uai, AccountScreen()];

    final _listAppbar = <Widget>[
      Text(style: TextStyle(color: Colors.white), 'HOME'),
      Text(style: TextStyle(color: Colors.white), 'PRODUK'),
      Text(style: TextStyle(color: Colors.white), 'AKUN'),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: _listAppbar[_selectedTabindex],
        backgroundColor: Colors.blue,
      ),

      body: _listHalaman[_selectedTabindex],

      bottomNavigationBar: _bottomNavBar,
    );
  }
}
