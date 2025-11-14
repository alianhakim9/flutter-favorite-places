import 'dart:io';

import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/models/place_location.dart';
import 'package:favorite_places/providers/user_places.dart';
import 'package:favorite_places/widgets/image_input.dart';
import 'package:favorite_places/widgets/location_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});
  @override
  ConsumerState<AddPlaceScreen> createState() {
    return _AddPlaceScreenState();
  }
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _titleController = TextEditingController();
  File? _selectedImage;
  PlaceLocation? _selectedLocation;

  void _savePlace() {
    final enteredTitle = _titleController.text;
    // final enteredLocation = _locationController.text; // Ambil nilai lokasi

    // Perbarui validasi untuk memastikan lokasi juga diisi
    if (enteredTitle.isEmpty ||
        _selectedImage == null ||
        _selectedLocation == null) {
      // Dalam aplikasi nyata, Anda bisa menampilkan pesan error/snack bar
      return;
    }

    final place = Place(
      title: enteredTitle,
      image: _selectedImage!,
      location: _selectedLocation!,
    );

    ref.read(userPlacesProvider.notifier).addPlace(place);

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _titleController.dispose();
    // _locationController.dispose(); // Pastikan controller lokasi di-dispose
    super.dispose();
  }

  // Desain Input Field yang mengikuti mockup (tanpa border bawah yang jelas)
  InputDecoration _getInputDecoration({
    required String labelText,
    required String hintText,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
      border: const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Colors.grey, // Border tipis abu-abu
        ),
      ),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color:
              Theme.of(
                context,
              ).colorScheme.onSurfaceVariant.withValues(
                alpha: 0.5,
              ),
        ),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary,
          width: 2.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Sesuaikan dengan desain: Tombol Back sudah standar di Flutter
        title: const Text('Add New Place'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          24,
          24,
          24,
          16,
        ), // Padding lebih besar
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch, // Agar tombol jadi full width
          children: [
            ImageInput(
              onPickImage: (image) {
                _selectedImage = image;
              },
            ),

            const SizedBox(height: 32),

            LocationInput(
              onSelectLocation: (location) => {_selectedLocation = location},
            ),

            const SizedBox(height: 32),

            // --- 2. Title Input ---
            TextField(
              decoration: _getInputDecoration(
                labelText: 'Title',
                hintText: 'e.g., Eiffel Tower',
              ),
              controller: _titleController,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: _savePlace,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade400, // Warna hijau/teal solid
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 4,
              ),
              child: Text(
                'Add to Favorites',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
