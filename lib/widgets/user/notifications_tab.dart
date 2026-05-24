import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:pauseguitare/theme/app_colors.dart';

class NotificationsTab extends StatelessWidget {
  const NotificationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Activez les notifications pour cette application dans les réglages de votre appareil, pour choisir les informations à recevoir.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              AppSettings.openAppSettings(type: AppSettingsType.notification);
            },
            child: const Text('Accéder aux réglages'),
          ),
        ],
      ),
    );
  }
}
