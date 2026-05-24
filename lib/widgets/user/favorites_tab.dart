import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pauseguitare/models/programme.dart';
import 'package:pauseguitare/models/programme_artist.dart';
import 'package:pauseguitare/services/programme_api.dart';
import 'package:pauseguitare/theme/app_colors.dart';
import 'package:pauseguitare/widgets/user/favorite_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesTab extends StatefulWidget {
  const FavoritesTab({super.key});

  @override
  State<FavoritesTab> createState() => _FavoritesTabState();
}

class _FavoritesTabState extends State<FavoritesTab> {
  List<ProgrammeArtist> _favorites = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _loading = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final List<String> favoriteIds = prefs.getStringList('favorites') ?? [];

    if (favoriteIds.isEmpty) {
      setState(() {
        _favorites = [];
        _loading = false;
      });
      return;
    }

    try {
      final List<Programme> programmes = await ProgrammeApi().getAll();
      final List<ProgrammeArtist> all = programmes
          .expand((p) => p.programmeArtists!.cast<ProgrammeArtist>())
          .toList();

      setState(() {
        _favorites = all.where((pa) => favoriteIds.contains(pa.id)).toList();
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _favorites = [];
        _loading = false;
      });
    }
  }

  Future<bool> _confirmRemoval(ProgrammeArtist pa) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer ce favori ?'),
        content: Text(
          'Voulez-vous vraiment retirer « ${pa.artistName ?? ''} » de vos favoris ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    return confirmed ?? false;
  }

  Future<void> _removeFavorite(ProgrammeArtist pa) async {
    final bool confirmed = await _confirmRemoval(pa);
    if (!confirmed) return;

    final prefs = await SharedPreferences.getInstance();
    final List<String> favorites = prefs.getStringList('favorites') ?? [];
    favorites.remove(pa.id);
    await prefs.setStringList('favorites', favorites);

    if (!mounted) return;
    setState(() {
      _favorites.removeWhere((item) => item.id == pa.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('« ${pa.artistName ?? ''} » retiré des favoris'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildEmptyState() {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 80,
                  color: AppColors.secondary,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Aucun favori pour le moment.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Explorez la programmation et ajoutez vos concerts préférés.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => context.goNamed('programmation'),
                  icon: const Icon(Icons.music_note),
                  label: const Text('Voir la programmation'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: _loadFavorites,
      child: _favorites.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final pa = _favorites[index];
                return FavoriteItem(
                  programmeArtist: pa,
                  onRemove: () => _removeFavorite(pa),
                );
              },
            ),
    );
  }
}
