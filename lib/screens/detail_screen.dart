import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, dynamic> data;
  DetailScreen({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data['nama'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Implementasi Image.network sesuai materi praktikum [cite: 29]
            // Menggunakan BoxFit.cover agar menutupi ruang dengan rapi
            Image.network(
              'https://jateng.inews.id/berita/7-tempat-wisata-di-jawa-tengah',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Center(
                    child:
                        CircularProgressIndicator()); // Placeholder saat memuat [cite: 31]
              },
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lokasi: ${data['lokasi']}",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue)),
                  SizedBox(height: 10),
                  Divider(),
                  SizedBox(height: 10),
                  Text(data['deskripsi'] ?? "Tidak ada deskripsi.",
                      style: TextStyle(fontSize: 16, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
