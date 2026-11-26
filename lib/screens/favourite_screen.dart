import 'package:material_ui/material_ui.dart';

import '../models/song_model.dart';
import '../theme/colors.dart';

class FavouriteScreen extends StatelessWidget {
  final List<SongModel> favoriteSongs;
  final ValueChanged<SongModel> onFavoriteTap;

  const FavouriteScreen({
    super.key,
    required this.favoriteSongs,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HarmonyColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Favorites',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                '${favoriteSongs.length} Favorite Songs',
                style: const TextStyle(
                  color: HarmonyColors.muted,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 25),

              Expanded(
                child: favoriteSongs.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        itemCount: favoriteSongs.length,
                        itemBuilder: (context, index) {
                          final song = favoriteSongs[index];

                          return _buildSongTile(song);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Empty State
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: HarmonyColors.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border_rounded,
              color: HarmonyColors.accent,
              size: 55,
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'No Favorites Yet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Songs you like will appear here.',
            style: TextStyle(color: HarmonyColors.muted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // Favorite Song Card
  Widget _buildSongTile(SongModel song) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: HarmonyColors.surface,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              gradient: song.gradient,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.music_note_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  song.artist,
                  style: const TextStyle(
                    color: HarmonyColors.muted,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  song.duration,
                  style: const TextStyle(
                    color: HarmonyColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () => onFavoriteTap(song),
            icon: const Icon(
              Icons.favorite_rounded,
              color: HarmonyColors.accent,
              size: 23,
            ),
          ),
        ],
      ),
    );
  }
}
