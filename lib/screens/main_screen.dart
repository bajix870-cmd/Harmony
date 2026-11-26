import 'package:material_ui/material_ui.dart';

import '../models/song_model.dart';
import '../theme/colors.dart';

import '../widgets/bottom_nav_bar.dart';

import 'home_screen.dart';
import 'library_screen.dart';
import 'favourite_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // الصفحة الحالية
  int _currentIndex = 2;

  // قائمة الأغاني المفضلة
  final Set<String> _favoriteSongTitles = {};

  // تبديل حالة الأغنية المفضلة
  void _toggleFavorite(SongModel song) {
    setState(() {
      if (_favoriteSongTitles.contains(song.title)) {
        _favoriteSongTitles.remove(song.title);
      } else {
        _favoriteSongTitles.add(song.title);
      }
    });
  }

  // استخراج الأغاني المفضلة
  List<SongModel> get _favoriteSongs {
    return sampleSongs
        .where((song) => _favoriteSongTitles.contains(song.title))
        .toList();
  }

  // تغيير الصفحة
  void _changePage(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HarmonyColors.background,

      body: IndexedStack(
        index: _currentIndex,
        children: [
          LibraryScreen(
            favoriteSongTitles: _favoriteSongTitles,
            onFavoriteTap: _toggleFavorite,
          ),

          FavouriteScreen(
            favoriteSongs: _favoriteSongs,
            onFavoriteTap: _toggleFavorite,
          ),

          HomeScreen(
            favoriteSongTitles: _favoriteSongTitles,
            onFavoriteTap: _toggleFavorite,
          ),

          SearchScreen(
            favoriteSongTitles: _favoriteSongTitles,
            onFavoriteTap: _toggleFavorite,
          ),

          const ProfileScreen(),
        ],
      ),

      bottomNavigationBar: HarmonyBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _changePage,
      ),
    );
  }
}
