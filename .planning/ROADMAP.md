# Roadmap: Gateway Experience App

## Overview

Von der leeren Flutter-App zur vollständigen Gateway Experience Anwendung mit drei Focus-Leveln (3, 10, 12). Der Weg führt über eine solide technische Basis mit Audio-Engine, strukturierte Inhaltsarchitektur und schließlich die Befüllung mit den Gateway-Techniken basierend auf dem CIA-Dokument von 1983.

## Domain Expertise

None

## Phases

**Phase Numbering:**
- Integer phases (1, 2, 3): Planned milestone work
- Decimal phases (2.1, 2.2): Urgent insertions (marked with INSERTED)

- [x] **Phase 1: Foundation** - Flutter-Projekt, Architektur, Navigation, Lokalisierung
- [x] **Phase 2: Audio Engine** - Binaurale Beat-Generierung, Audio-Player, Frequenz-Synthese
- [x] **Phase 3: Content Architecture** - Datenmodelle, Focus-Level-Struktur, Progressionssystem
- [x] **Phase 4: Focus 3 Content** - Theorie & Techniken für Focus 3 (Einführung)
- [x] **Phase 5: Focus 10 Content** - Theorie & Techniken für Focus 10 (Mind awake, body asleep)
- [x] **Phase 6: Focus 12 Content** - Theorie & Techniken für Focus 12 (Erweiterte Wahrnehmung)
- [x] **Phase 7: Polish & Release** - UI-Feinschliff, Offline-Validierung, Play Store Release

## Phase Details

### Phase 1: Foundation
**Goal**: Lauffähiges Flutter-Projekt mit Basis-Architektur, Navigation und deutscher/englischer Lokalisierung
**Depends on**: Nothing (first phase)
**Research**: Unlikely (established Flutter patterns)
**Plans**: 2 (complete)

Key deliverables:
- Flutter-Projekt mit sauberer Ordnerstruktur
- Navigation zwischen Screens (Home, Focus-Level-Auswahl, Theorie, Session)
- i18n Setup für Deutsch und Englisch
- Basis-Theme und Design-System

### Phase 2: Audio Engine
**Goal**: Funktionierende Audio-Engine die binaurale Beats in Echtzeit generieren und abspielen kann
**Depends on**: Phase 1
**Research**: Likely (specialized audio DSP)
**Research topics**: Flutter audio libraries (just_audio, audioplayers), binaural beat generation algorithms, real-time audio synthesis in Dart
**Plans**: 2

Key deliverables:
- Audio-Service für Wiedergabe
- Binaurale Beat-Generator (links/rechts Frequenz-Differenz)
- Frequenz-Parameter (Carrier, Beat-Frequenz für Theta/Alpha/etc.)
- Background audio support
- Kopfhörer-Hinweis UI

### Phase 3: Content Architecture
**Goal**: Datenstrukturen und Progressionslogik für Focus-Level, Theorie-Module und Sessions
**Depends on**: Phase 1
**Research**: Unlikely (internal data modeling)
**Plans**: 2

Key deliverables:
- Focus-Level Datenmodell (Focus 3, 10, 12)
- Theorie-Modul Struktur (Titel, Inhalt, Bilder)
- Session-Modell (Audio-Parameter, Dauer, Anleitung)
- Progressions-Service (Unlock-Logik, Fortschritt speichern)
- Lokale Persistenz (SharedPreferences/Hive)

### Phase 4: Focus 3 Content
**Goal**: Vollständige Inhalte für Focus 3 — Einführung in Hemi-Sync und Grundtechniken
**Depends on**: Phase 2, Phase 3
**Research**: Unlikely (content based on CIA document)
**Plans**: 2

Key deliverables:
- Theorie: Einführung Hemi-Sync, Gehirnwellen-Synchronisation
- Technik: Energy Conversion Box (Visualisierung)
- Technik: Resonant Tuning (Summen/Vibration)
- Technik: Gateway Affirmation
- Audio-Sessions mit Theta-binauralen Beats

### Phase 5: Focus 10 Content
**Goal**: Vollständige Inhalte für Focus 10 — "Mind awake, body asleep" Zustand
**Depends on**: Phase 4
**Research**: Unlikely (content creation)
**Plans**: TBD

Key deliverables:
- Theorie: Focus 10 Zustand erklärt
- Technik: Progressive physische Entspannung
- Technik: Energy Balloon Visualisierung
- Audio-Sessions für tiefe Entspannung

### Phase 6: Focus 12 Content
**Goal**: Vollständige Inhalte für Focus 12 — Erweiterte Wahrnehmung
**Depends on**: Phase 5
**Research**: Unlikely (content creation)
**Plans**: TBD

Key deliverables:
- Theorie: Erweiterte Wahrnehmung, Bewusstseinserweiterung
- Technik: Problem Solving
- Technik: Patterning
- Technik: Color Breathing
- Technik: Energy Bar Tool
- Audio-Sessions für erweiterte Zustände

### Phase 7: Polish & Release
**Goal**: App bereit für Google Play Store Release
**Depends on**: Phase 6
**Research**: Likely (Play Store requirements)
**Research topics**: Google Play Store guidelines, Flutter release build, app signing, store listing requirements
**Plans**: TBD

Key deliverables:
- UI-Feinschliff und Konsistenz
- Offline-Funktionalität validieren
- App-Icon und Store-Assets
- Privacy Policy
- Play Store Listing
- Signed Release Build

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 1. Foundation | 2/2 | Complete | 2026-01-12 |
| 2. Audio Engine | 2/2 | Complete | 2026-01-12 |
| 3. Content Architecture | 2/2 | Complete | 2026-01-12 |
| 4. Focus 3 Content | 2/2 | Complete | 2026-01-12 |
| 5. Focus 10 Content | 1/1 | Complete | 2026-01-12 |
| 6. Focus 12 Content | 1/1 | Complete | 2026-01-12 |
| 7. Polish & Release | 2/2 | Complete | 2026-01-13 |

**Milestone 1.0.0 Complete** - Gateway Experience ready for Play Store submission.
