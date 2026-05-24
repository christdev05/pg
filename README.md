# Pause Guitare — Évaluation Flutter (Festival)

## Ce qui a été ajouté

### 1. Écran utilisateur
- Nouvel écran `UserScreen` (`lib/screens/user_screen.dart`) accessible via la route `/user`.
- Route `/user` ajoutée dans `lib/services/router_service.dart`.
- Le bouton utilisateur de la `Navbar` (`lib/widgets/shared/navbar.dart`) navigue vers `/user`.

### 2. Menu à onglets
- `lib/pages/user_page.dart` : `DefaultTabController` + `TabBar` + `TabBarView` avec 2 onglets (**Favoris**, **Notifications**).

### 3. Onglet Favoris
- `lib/widgets/user/favorites_tab.dart` : lecture des favoris depuis `SharedPreferences`, récupération des programmes via `ProgrammeApi`, affichage dans une `ListView.builder`.
- `lib/widgets/user/favorite_item.dart` : nom de l'artiste, date (`intl` formaté en français), heure de début/fin, icône `delete` pour supprimer.
- Suppression d'un favori → mise à jour immédiate de la liste via `setState`.

### 4. Onglet Notifications
- `lib/widgets/user/notifications_tab.dart` : texte d'information + bouton **« Accéder aux réglages »** qui ouvre les réglages de notification de l'appareil via `AppSettings.openAppSettings(type: AppSettingsType.notification)`.

### 5. Dépendance ajoutée
- [`app_settings`](https://pub.dev/packages/app_settings) `^5.1.1` — ouverture des réglages système.

---

## Architecture

```
lib/
├── pages/
│   └── user_page.dart             # contenu de la page (TabBar + TabBarView)
├── screens/
│   └── user_screen.dart           # Scaffold (Navbar, FloatingButton, BottomNavbar)
├── services/
│   └── router_service.dart        # route /user ajoutée
└── widgets/
    ├── shared/
    │   └── navbar.dart            # bouton utilisateur → navigation vers /user
    └── user/
        ├── favorites_tab.dart     # onglet 1 — ListView des favoris
        ├── favorite_item.dart     # item d'un favori (nom, date, horaires, supprimer)
        └── notifications_tab.dart # onglet 2 — texte + bouton réglages
```
