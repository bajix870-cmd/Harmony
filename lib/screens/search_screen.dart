import 'package:material_ui/material_ui.dart';

import '../models/song_model.dart';
import '../theme/colors.dart';

class SearchScreen extends StatefulWidget {
  final Set<String> favoriteSongTitles;
  final ValueChanged<SongModel> onFavoriteTap;

  const SearchScreen({
    super.key,
    required this.favoriteSongTitles,
    required this.onFavoriteTap,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  // Filter songs according to search query
  List<SongModel> get _filteredSongs {
    if (_searchQuery.trim().isEmpty) {
      return [];
    }

    return sampleSongs.where((song) {
      final title = song.title.toLowerCase();
      final artist = song.artist.toLowerCase();
      final query = _searchQuery.trim().toLowerCase();

      return title.contains(query) || artist.contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredSongs;

    return Scaffold(
      backgroundColor: HarmonyColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            // Header
            const Text(
              'Search',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Find your favorite music',
              style: TextStyle(color: HarmonyColors.muted, fontSize: 13),
            ),

            const SizedBox(height: 25),

            // Search Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: HarmonyColors.surface,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: HarmonyColors.divider),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Songs, artists...',
                  hintStyle: const TextStyle(
                    color: HarmonyColors.muted,
                    fontSize: 13,
                  ),
                  icon: const Icon(
                    Icons.search_rounded,
                    color: HarmonyColors.accent,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();

                            setState(() {
                              _searchQuery = '';
                            });
                          },
                          icon: const Icon(
                            Icons.close_rounded,
                            color: HarmonyColors.muted,
                          ),
                        )
                      : null,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Search Results
            if (_searchQuery.trim().isEmpty) ...[
              _buildInitialState(),
            ] else if (results.isEmpty) ...[
              _buildNoResultsState(),
            ] else ...[
              Text(
                '${results.length} Results Found',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              ...results.map((song) {
                final isFavorite = widget.favoriteSongTitles.contains(
                  song.title,
                );

                return _buildSongResult(song, isFavorite);
              }),
            ],
          ],
        ),
      ),
    );
  }

  // Initial Search State
  Widget _buildInitialState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 70),
        child: Column(
          children: [
            Icon(
              Icons.library_music_rounded,
              size: 75,
              color: HarmonyColors.primary.withValues(alpha: 0.7),
            ),

            const SizedBox(height: 20),

            const Text(
              'Discover Your Music',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Search for songs or artists',
              style: TextStyle(color: HarmonyColors.muted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // No Results State
  Widget _buildNoResultsState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 65),
        child: Column(
          children: [
            const Icon(
              Icons.search_off_rounded,
              size: 65,
              color: HarmonyColors.muted,
            ),

            const SizedBox(height: 18),

            const Text(
              'No Results Found',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Try searching with another name.',
              style: TextStyle(color: HarmonyColors.muted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // Song Result Card
  Widget _buildSongResult(SongModel song, bool isFavorite) {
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
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              gradient: song.gradient,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.music_note_rounded,
              color: Colors.white,
              size: 28,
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
              ],
            ),
          ),

          IconButton(
            onPressed: () => widget.onFavoriteTap(song),
            icon: Icon(
              isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: isFavorite ? HarmonyColors.accent : HarmonyColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
