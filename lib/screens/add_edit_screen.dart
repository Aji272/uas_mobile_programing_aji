import 'package:flutter/material.dart';
import '../helpers/db_helper.dart';

class AddEditScreen extends StatefulWidget {
  final Map<String, dynamic>? data;
  AddEditScreen({this.data});

  @override
  _AddEditScreenState createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final DbHelper _dbHelper = DbHelper();

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      _namaController.text = widget.data!['nama'];
      _lokasiController.text = widget.data!['lokasi'];
      _deskripsiController.text = widget.data!['deskripsi'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.data == null ? "Tambah Wisata" : "Edit Wisata")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(labelText: "Nama Wisata"),
                validator: (v) => v!.isEmpty ? "Nama tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: _lokasiController,
                decoration: InputDecoration(labelText: "Lokasi"),
                validator: (v) =>
                    v!.isEmpty ? "Lokasi tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: _deskripsiController,
                decoration: InputDecoration(labelText: "Deskripsi"),
                maxLines: 3,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    Map<String, dynamic> row = {
                      'nama': _namaController.text,
                      'lokasi': _lokasiController.text,
                      'deskripsi': _deskripsiController.text,
                    };
                    if (widget.data == null) {
                      await _dbHelper.insertWisata(row);
                    } else {
                      await _dbHelper.updateWisata(widget.data!['id'], row);
                    }
                    Navigator.pop(context);
                  }
                },
                child: Text("Simpan"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
