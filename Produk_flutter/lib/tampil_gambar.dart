import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

class ImageFromServer extends StatefulWidget {
  @override
  _ImageFromServerState createState() => _ImageFromServerState();
}

class _ImageFromServerState extends State<ImageFromServer> {
  Uint8List? _imageBytes;
  final String imageUrl =
      'http://127.0.0.1:8000/storage/photo-user/sdsuDmYQ.png'; // Ganti dengan URL gambar dari server

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<Uint8List?> getImageBytes(String imageUrl) async {
    try {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        print('Gagal mengambil gambar: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<void> _loadImage() async {
    final bytes = await getImageBytes(imageUrl);
    setState(() {
      _imageBytes = bytes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gambar dari Server')),
      body: Center(
        child: _imageBytes == null
            ? CircularProgressIndicator()
            : Image.memory(
                _imageBytes!,
                fit: BoxFit.cover, // Sesuaikan dengan kebutuhan
              ),
      ),
    );
  }
}
