import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:toko_merchendise_hmif/models/kategori.dart';
import 'package:toko_merchendise_hmif/controller/kategoriController.dart';

class HalamanKategori extends StatefulWidget {
  const HalamanKategori({Key? key}) : super(key: key);
  
  @override
  State<HalamanKategori> createState() => _HalamanKategoriState();
}

class _HalamanKategoriState extends State<HalamanKategori> {
  Barangcontroller kategoriController = Barangcontroller();
  List<Kategori> listKategori = [];

  @override
  void initState() {
    super.initState();
    bacaData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Kategori')),
      body: daftarKategori(),
    );
  }
  
  void bacaData() async {
    String response = await kategoriController.fecthData();
    final data = jsonDecode(response);
    setState(() {
      listKategori = (data as List).map((e) => Kategori.fromJson(e)).toList();
    });
  }

 Widget daftarKategori() {
    if(listKategori.isEmpty){
      return CircularProgressIndicator();
    } else {  
      return ListView.builder(
        itemCount: listKategori.length,
        itemBuilder: (BuildContext context, int index) {
          final barang = listKategori[index];
          return ListTile(
            title: Text(listKategori[index].nama),
            subtitle: Text(listKategori[index].deskripsi),
          );
        },
      );
    }
  }
}
