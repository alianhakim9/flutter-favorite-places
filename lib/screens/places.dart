import 'package:favorite_places/providers/user_places.dart';
import 'package:favorite_places/screens/add_place.dart';
import 'package:favorite_places/widgets/place_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlaceListScreen extends ConsumerWidget {
  const PlaceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userPlaces = ref.watch(userPlacesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorite Places',
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        centerTitle: false,
        actions: [
          // Ikon Profil (menggantikan ikon Add di AppBar)
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              // Placeholder untuk gambar profil
              backgroundImage: NetworkImage(
                'https://placehold.co/32x32/1a1a1a/ffffff?text=U',
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal.shade400,
        shape: const CircleBorder(),
        onPressed: () => {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (ctx) => const AddPlaceScreen())),
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 30,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // Menghilangkan Padding di Scaffold, Card akan mengatur margin sendiri
      body: PlaceList(
        places: userPlaces,
      ),
    );
  }
}
