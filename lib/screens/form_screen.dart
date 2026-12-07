import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/menu_model.dart';

class FormScreen extends StatefulWidget {
  final MenuModel? menu;
  const FormScreen({super.key, this.menu});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _hargaController;
  late TextEditingController _deskripsiController;
  late TextEditingController _gambarController;
  String _selectedKategori = 'Makanan Berat';

  final List<String> _kategoriList = [
    'Makanan Berat',
    'Minuman',
    'Camilan',
  ];

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.menu?.nama ?? '');
    _hargaController =
        TextEditingController(text: widget.menu?.harga.toString() ?? '');
    _deskripsiController =
        TextEditingController(text: widget.menu?.deskripsi ?? '');
    _gambarController = TextEditingController(
        text: widget.menu?.gambarUrl ??
            'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600');
    if (widget.menu != null) {
      _selectedKategori = widget.menu!.kategori;
    }
  }

  Future<void> _saveData() async {
    if (_formKey.currentState!.validate()) {
      final menuData = MenuModel(
        id: widget.menu?.id,
        nama: _namaController.text,
        kategori: _selectedKategori,
        harga: int.parse(_hargaController.text),
        deskripsi: _deskripsiController.text,
        gambarUrl: _gambarController.text,
      );

      if (widget.menu == null) {
        await DbHelper.instance.insertMenu(menuData);
      } else {
        await DbHelper.instance.updateMenu(menuData);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.menu == null
                ? 'Menu baru berhasil ditambahkan'
                : 'Perubahan berhasil disimpan'),
          ),
        );
        Navigator.pop(context, menuData);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.menu != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Data Menu' : 'Tambah Data Menu'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Menu',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val!.isEmpty ? 'Nama menu wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedKategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: _kategoriList
                    .map((kat) => DropdownMenuItem(value: kat, child: Text(kat)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedKategori = val!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Harga (Rp)',
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val!.isEmpty) return 'Harga wajib diisi';
                  if (int.tryParse(val) == null) return 'Masukkan angka valid';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _gambarController,
                decoration: const InputDecoration(
                  labelText: 'URL Gambar Menu',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val!.isEmpty ? 'URL gambar wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val!.isEmpty ? 'Deskripsi wajib diisi' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _saveData,
                  child: Text(isEdit ? 'SIMPAN PERUBAHAN' : 'TAMBAH MENU'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
