import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pauseguitare/models/programme_artist.dart';
import 'package:pauseguitare/theme/app_colors.dart';

class FavoriteItem extends StatelessWidget {
  final ProgrammeArtist programmeArtist;
  final VoidCallback onRemove;

  const FavoriteItem({
    super.key,
    required this.programmeArtist,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final String formattedDate = programmeArtist.day != null
        ? DateFormat(
            'EEEE dd/MM',
            'fr_FR',
          ).format(DateTime.parse(programmeArtist.day!))
        : '';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  programmeArtist.artistName ?? '',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(formattedDate),
                Text(
                  '${programmeArtist.timeStart ?? ''} - ${programmeArtist.timeEnd ?? ''}',
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete),
            color: AppColors.primary,
            tooltip: 'Supprimer le favori',
          ),
        ],
      ),
    );
  }
}
