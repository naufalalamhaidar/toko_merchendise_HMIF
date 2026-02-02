import 'package:flutter/material.dart';
import 'package:numberpicker/numberpicker.dart';



class HalamanTambahBarang extends StatefulWidget {
  @override
  _HalamanTambahBarangState createState() => _HalamanTambahBarangState();
}


class _HalamanTambahBarangState extends State<HalamanTambahBarang> {
  final _formKey = GlobalKey<FormState>();
  String _namaBarang = '';
  int _jumlahBarang = 1; // numberpicker
  int _harga = 100000; // harga awal (Rp 100.000)

  final String _assetImage = 'assets/images/default-img.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      appBar: AppBar(
        title: Text('Tambah Barang'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 20), // spacing langsung di bawah padding

              TextFormField(
                decoration: InputDecoration(labelText: 'Nama Barang'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Mohon masukkan nama barang';
                  }
                  return null;
                },
                onSaved: (value) {
                  _namaBarang = value!;
                },
              ),

              SizedBox(height: 16),
              JumlahPicker(
                value: _jumlahBarang,
                min: 1,
                max: 100,
                onChanged: (value) => setState(() => _jumlahBarang = value),
              ),

              SizedBox(height: 12),
              HargaPicker(
                value: _harga,
                step: 10000,
                min: 0,
                max: 10000000,
                onChanged: (value) => setState(() => _harga = value),
              ),
              SizedBox(height: 12),
              // Penjelasan cara menambahkan gambar ke galeri
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Tambahkan gambar ke galeri dengan menaruh file gambar di folder `assets/images` (mis. item1.png) lalu jalankan `flutter pub get`. Ketuk kotak di bawah untuk membuka gallery.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text('Instruksi menambahkan gambar'),
                            content: Text('1) Simpan gambar ke: assets/images/item1.png\n2) Buka terminal proyek dan jalankan:\n   flutter pub get\n3) Jalankan aplikasi kembali (flutter run -d chrome).'),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(context), child: Text('OK')),
                            ],
                          ),
                        );
                      },
                      child: Text('Cara Tambah Gambar'),
                    ),
                  ],
                ),
              ),
              // Gambar asset tunggal di tengah; ketuk untuk buka gallery (fullscreen)
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ImageGalleryPage(imagePath: _assetImage)),
                  ),
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300, width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Image.asset(
                      _assetImage,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, st) => Center(child: Icon(Icons.broken_image, size: 48)),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Barang "$_namaBarang" (x$_jumlahBarang) - Rp $_harga disimpan')),
                    );
                    Navigator.pop(context, true);
                  }
                },
                child: Text('Simpan Barang'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class JumlahPicker extends StatefulWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;

  const JumlahPicker({Key? key, required this.value, required this.onChanged, this.min = 1, this.max = 100}) : super(key: key);

  @override
  _JumlahPickerState createState() => _JumlahPickerState();
}

class _JumlahPickerState extends State<JumlahPicker> {
  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Jumlah: $_current'),
        NumberPicker(
          value: _current,
          minValue: widget.min,
          maxValue: widget.max,
          onChanged: (val) {
            setState(() => _current = val);
            widget.onChanged(val);
          },
        ),
      ],
    );
  }
}

class HargaPicker extends StatefulWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final int step;

  const HargaPicker({Key? key, required this.value, required this.onChanged, this.min = 0, this.max = 10000000, this.step = 10000}) : super(key: key);

  @override
  _HargaPickerState createState() => _HargaPickerState();
}

class _HargaPickerState extends State<HargaPicker> {
  late int _index;
  late int _minIndex;
  late int _maxIndex;

  @override
  void initState() {
    super.initState();
    _index = (widget.value / widget.step).round();
    _minIndex = (widget.min / widget.step).round();
    _maxIndex = (widget.max / widget.step).round();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Harga: Rp ${_index * widget.step}'),
        NumberPicker(
          value: _index,
          minValue: _minIndex,
          maxValue: _maxIndex,
          onChanged: (val) {
            setState(() => _index = val);
            widget.onChanged(val * widget.step);
          },
        ),
      ],
    );
  }
}

class ImageGalleryPage extends StatelessWidget {
  final String imagePath;
  const ImageGalleryPage({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gallery')),
      body: Center(
        child: InteractiveViewer(
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain,
            errorBuilder: (ctx, err, st) => Center(child: Icon(Icons.broken_image, size: 64)),
          ),
        ),
      ),
    );
  }
}