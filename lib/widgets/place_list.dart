import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/screens/place_detail.dart';
import 'package:flutter/material.dart';

class PlaceList extends StatelessWidget {
  const PlaceList({
    super.key,
    required this.places,
  });

  final List<Place> places;

  // Fungsi tiruan untuk data lokasi agar sesuai mockup
  String _getMockLocation(String title) {
    if (title.contains('Eiffel')) return 'Paris, France';
    if (title.contains('Kyoto')) return 'Japan';
    // Menggunakan data tiruan untuk simulasi subtitle lokasi
    return 'Santorini, Greece';
  }

  // Fungsi tiruan untuk jumlah suka (like count)
  int _getMockLikes(String title) {
    if (title.contains('Eiffel')) return 45;
    if (title.contains('Kyoto')) return 12;
    return 8;
  }

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return Center(
        child: Text(
          'No places added yet',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      );
    }

    return ListView.builder(
      // Beri padding di bagian bawah agar FAB tidak menutupi item terakhir
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: places.length,
      itemBuilder: (ctx, index) {
        final place = places[index];

        return Card(
          elevation: 6,
          // Margin vertikal yang lebih besar
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => PlaceDetailScreen(place: place),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 1. Gambar Tempat (Full Width dengan sudut membulat) ---
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.file(
                    place.image,
                    height: 250, // Tinggi gambar yang cukup besar
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                // --- 2. Konten Teks dan Aksi ---
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Judul Tempat
                      Text(
                        place.title,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Lokasi Subtitle
                      Text(
                        places[index].location.address,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Baris Like Count di Kanan
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            _getMockLikes(place.title).toString(),
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: Colors.grey.shade600,
                                ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.favorite,
                            color: Theme.of(context).colorScheme.error,
                            size: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
