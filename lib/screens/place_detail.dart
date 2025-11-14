import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/screens/map.dart';
import 'package:flutter/material.dart';

class PlaceDetailScreen extends StatelessWidget {
  const PlaceDetailScreen({
    super.key,
    required this.place,
  });

  final Place place;

  String get _mockDescription =>
      'Menara Eiffel adalah salah satu ikon arsitektur paling terkenal di dunia. Dibangun pada tahun 1889 untuk Pameran Dunia, menara ini menjadi simbol cinta dan salah satu tujuan wisata paling populer di Paris. Pengunjung dapat naik ke puncak untuk menikmati pemandangan kota yang menakjubkan.';

  @override
  Widget build(BuildContext context) {
    // Warna utama yang digunakan di app (misalnya teal/hijau muda)
    final primaryColor = Theme.of(context).colorScheme.primary;

    // Untuk membuat UI seperti mockup, kita gunakan CustomScrollView
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Bagian atas: Gambar (SliverAppBar)
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                place.title,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 10.0,
                      color: Colors.black.withValues(
                        alpha: 0.5,
                      ),
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
              background: Hero(
                tag: place.id, // Gunakan Hero tag untuk animasi yang mulus
                child: Image.file(
                  place.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),

          // Bagian bawah: Detail (SliverList)
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: 0.1,
                        ),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Judul dan Lokasi
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  place.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium!
                                      .copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  place.location.address, // Lokasi
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),

                          // Ikon Hati/Like
                          const Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Icon(
                              Icons.favorite,
                              color: Colors.red,
                              size: 32,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Tombol Aksi
                      Row(
                        children: [
                          // Tombol "View on Map"
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Aksi untuk View on Map
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (ctx) => MapScreen(
                                      location: place.location,
                                      isSelecting: false,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.map_outlined,
                                color: Colors.white,
                              ),
                              label: const Text(
                                'View on Map',
                                style: TextStyle(color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors
                                    .teal
                                    .shade400, // Warna hijau/teal solid
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 4,
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),

                          // Tombol "Share"
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // Aksi untuk Share
                              },
                              icon: const Icon(Icons.share, color: Colors.grey),
                              label: const Text(
                                'Share',
                                style: TextStyle(color: Colors.grey),
                              ),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                side: const BorderSide(color: Colors.grey),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Deskripsi
                      Text(
                        _mockDescription,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          height: 1.5,
                        ),
                      ),

                      // Padding ekstra agar konten bisa di-scroll sepenuhnya
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
