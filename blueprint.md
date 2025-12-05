# Project Blueprint: StatusSnap

## Overview

StatusSnap is a Flutter application designed to provide a seamless and visually appealing experience for viewing, saving, and sharing WhatsApp statuses. The app is built with a focus on modern design principles, user-friendliness, and performance.

## Style, Design, and Features

This section documents the cumulative design decisions and features implemented in the application.

### Version 1.0

*   **Initial Setup**
    *   Flutter project initialization.
    *   Core dependencies added: `provider`, `google_fonts`, `lottie`, `share_plus`.

*   **Splash Screen**
    *   Implemented an animated splash screen using a Lottie animation to provide a professional and engaging app launch experience.
    *   Set a native splash screen background color to match the animated splash screen for a smoother transition.

*   **Core UI & Navigation**
    *   Implemented a `TabBar` for switching between "Images" and "Videos" on the home screen.
    *   Created a dedicated `SettingsScreen` and `GalleryScreen`.

*   **Theming & Visuals**
    *   Centralized theme management in `app/theme.dart`.
    *   Support for both **Light and Dark Mode** with a toggle in the settings.
    *   Used `ColorScheme.fromSeed` with a Teal primary color for a consistent Material 3 look.
    *   Integrated `google_fonts` (specifically "Poppins") for custom typography.
    *   Added a subtle noise texture to the main background for a premium feel.

*   **Status Viewing**
    *   Grid-based layout to display available statuses.
    *   Asynchronous loading of statuses with a shimmer effect to indicate progress.
    *   Applied a drop shadow to status thumbnails for a "lifted" card effect, adding depth.
    *   Implemented a visually appealing "empty state" screen with icons and helpful text when no statuses are available.
    *   Enhanced video thumbnails with a gradient overlay and a clear play icon for better visual distinction.

*   **Core Functionality**
    *   **Saving Statuses:** Users can save both image and video statuses to their device's gallery.
    *   **Sharing Statuses:** Users can share statuses with other apps using the native share sheet.
    *   **Reposting Statuses:** Users can easily repost a status back to WhatsApp.
    *   **Viewing Saved Statuses:** A dedicated gallery screen displays all saved statuses.
    *   **Deleting Saved Statuses:** Users can delete saved statuses from the gallery.

*   **Settings Page**
    *   Restructured into organized sections (Appearance, About, Support) using cards.
    *   Added icons to each setting for better visual communication.
    *   Included options for: Theme Toggle, About, Privacy Policy, Rate App, and Share App.
