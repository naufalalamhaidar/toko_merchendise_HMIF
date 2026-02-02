import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:toko_merchendise_hmif/controller/barangController.dart';
import 'package:toko_merchendise_hmif/models/barang.dart';
import 'package:toko_merchendise_hmif/views/addBarang.dart';

class HalamanBarang extends StatefulWidget {
  const HalamanBarang({super.key});

  @override
  State<HalamanBarang> createState() => _HalamanBarangState();
}

class _HalamanBarangState extends State<HalamanBarang> {
  Barangcontroller barangController = Barangcontroller();
  String _temp = "waiting controller......"; 
  List<Barang> listBarang = [];

  @override
  void initState() {
    super.initState();
    bacaData();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Barang'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Cari Barang',
                icon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                    var cariBarang = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: daftarBarang(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        tooltip: 'Tambah Barang',
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HalamanTambahBarang()),
          );
          if (result == true) {
            // jika berhasil tambah, reload data
            bacaData();
          }
        },
      ),
    );
  }

  bacaData() async {
    setState(() {
      _temp = 'Memuat...';
      listBarang = [];
    });

    try {
      final value = await barangController.fecthData();
      final Map json = jsonDecode(value);
      if (json['data'] is List) {
        listBarang = (json['data'] as List).map((e) => Barang.fromJson(e)).toList();
        setState(() {
          _temp = listBarang.isEmpty ? 'Tidak ada data barang' : 'Sukses';
        });
      } else {
        setState(() {
          _temp = 'Format respons tidak valid';
        });
      }
    } catch (e) {
      setState(() {
        _temp = 'Gagal mengambil data: $e';
      });
    }
  }

  Widget daftarBarang() {
    if (listBarang.isEmpty) {
      // jika tidak ada data, tunjukkan pesan/opsi retry berdasarkan status _temp
      if (_temp.startsWith('Gagal') || _temp == 'Format respons tidak valid' || _temp == 'Tidak ada data barang') {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_temp, textAlign: TextAlign.center),
              SizedBox(height: 12),
              ElevatedButton(onPressed: bacaData, child: Text('Coba lagi')),
            ],
          ),
        );
      }

      // default: loading
      return Center(child: CircularProgressIndicator());
    } else {
      return ListView.builder(
        itemCount: listBarang.length,
        itemBuilder: (BuildContext context, int index) {
          final barang = listBarang[index];
          return ListTile(
            title: Text(barang.nama),
            subtitle: Text(barang.deskripsi),
          );
        },
      );
    }
  }
}
