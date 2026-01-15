import 'package:flutter/material.dart';
import '../helpers/db_helper.dart';
import 'detail_screen.dart';
import 'add_edit_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> _wisataList = [];
  final DbHelper _dbHelper = DbHelper();

  void _refreshData() async {
    final data = await _dbHelper.getWisata();
    setState(() {
      _wisataList = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _openWA() async {
    final url = Uri.parse("https://wa.me/628987433689");
    if (!await launchUrl(url)) throw 'Could not launch $url';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Wisata")),
      body: ListView.builder(
        itemCount: _wisataList.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            title: Text(_wisataList[index]['nama']),
            subtitle: Text(_wisataList[index]['lokasi']),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        DetailScreen(data: _wisataList[index]))),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () async {
                      await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  AddEditScreen(data: _wisataList[index])));
                      _refreshData();
                    }),
                IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await _dbHelper.deleteWisata(_wisataList[index]['id']);
                      _refreshData();
                    }),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
              heroTag: "wa",
              onPressed: _openWA,
              child: Icon(Icons.chat),
              backgroundColor: Colors.green),
          SizedBox(height: 10),
          FloatingActionButton(
              heroTag: "add",
              onPressed: () async {
                await Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AddEditScreen()));
                _refreshData();
              },
              child: Icon(Icons.add)),
        ],
      ),
    );
  }
}
