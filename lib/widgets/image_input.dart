import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageInput extends StatefulWidget {
  const ImageInput({
    super.key,
    required this.onPickImage,
  });

  final Function(File image) onPickImage;

  @override
  State<ImageInput> createState() {
    return _ImageInputState();
  }
}

class _ImageInputState extends State<ImageInput> {
  File? _selectedImage;

  // Fungsi untuk mengambil gambar dari kamera
  void _takePicture() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (pickedImage == null) {
      return;
    }

    setState(() {
      _selectedImage = File(pickedImage.path);
    });

    widget.onPickImage(_selectedImage!);
  }

  // Fungsi untuk memilih gambar dari galeri (fitur baru ditambahkan)
  void _pickImage() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
    );

    if (pickedImage == null) {
      return;
    }

    setState(() {
      _selectedImage = File(pickedImage.path);
    });

    widget.onPickImage(_selectedImage!);
  }

  // Menampilkan modal pilihan antara Camera atau Gallery
  void _showImageSourceDialog() {
    // Tutup modal jika sudah ada gambar dan user menekan area gambar
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(ctx);
                _takePicture();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(ctx);
                _pickImage();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- Konten Default (Sesuai Mockup: Ikon Kamera & Teks) ---
    Widget content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.camera_alt, // Ikon kamera di tengah
          color: Theme.of(context).colorScheme.onSurface,
          size: 40,
        ),
        const SizedBox(height: 8),
        Text(
          'Upload Image', // Teks 'Upload Image'
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );

    // Jika sudah ada gambar yang dipilih
    if (_selectedImage != null) {
      content = Image.file(
        _selectedImage!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }

    return GestureDetector(
      onTap: _showImageSourceDialog, // Panggil dialog saat area diklik
      child: Container(
        height: 250,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          // --- Border Putus-putus (Sesuai Mockup) ---
          border: Border.all(
            width: 2,
            color:
                Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(
                  alpha: 0.1,
                ),
            // style: BorderStyle.dashed,
          ),
          borderRadius: BorderRadius.circular(12), // Sudut membulat
        ),
        child: content,
      ),
    );
  }
}
