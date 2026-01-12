# Gateway Experience App

## What This Is

Eine Flutter-basierte Android-App, die die Techniken der Gateway Experience (Monroe Institute) zugänglich macht. Die App kombiniert theoretisches Wissen mit geführten Meditationssessions inklusive binauraler Beats, um Nutzer systematisch durch verschiedene Bewusstseinszustände (Focus-Level) zu führen.

## Core Value

Die binauralen Beats und Audio-Sessions müssen von erstklassiger Qualität sein — das ist das Herzstück der App und der Schlüssel zur Wirksamkeit der Gateway-Techniken.

## Requirements

### Validated

(None yet — ship to validate)

### Active

- [ ] Lineare Kursstruktur mit Freischaltung (Focus 3 → Focus 10 → Focus 12)
- [ ] Theorie-Module zu jedem Focus-Level mit Gateway-Konzepten
- [ ] Geführte Audio-Meditationen mit binauralen Beats
- [ ] Eigene binaurale Beat-Generierung (Hemi-Sync-ähnlich)
- [ ] Deutsche und englische Lokalisierung
- [ ] Offline-Funktionalität (alle Inhalte lokal verfügbar)
- [ ] Play Store Release-fähig

**Focus 3 Inhalte:**
- [ ] Theorie: Einführung Hemi-Sync, Gehirnwellen-Synchronisation
- [ ] Technik: Energy Conversion Box
- [ ] Technik: Resonant Tuning (Summen/Vibration)
- [ ] Technik: Gateway Affirmation
- [ ] Audio-Sessions mit binauralen Beats (Theta-Bereich)

**Focus 10 Inhalte:**
- [ ] Theorie: "Mind awake, body asleep" Zustand
- [ ] Technik: Progressive physische Entspannung
- [ ] Technik: Energy Balloon Visualisierung
- [ ] Audio-Sessions für tiefe Entspannung

**Focus 12 Inhalte:**
- [ ] Theorie: Erweiterte Wahrnehmung, Bewusstseinserweiterung
- [ ] Technik: Problem Solving
- [ ] Technik: Patterning
- [ ] Technik: Color Breathing
- [ ] Technik: Energy Bar Tool
- [ ] Audio-Sessions für erweiterte Zustände

### Out of Scope

- Community/Social Features — v1 fokussiert auf individuelle Praxis
- Tracking/Statistiken — keine detaillierten Fortschritts-Analysen in v1
- iOS Version — vorerst nur Android, Flutter ermöglicht spätere Erweiterung
- Focus 15 & 21 — fortgeschrittene Level für zukünftige Versionen
- Monetarisierung — App bleibt komplett kostenlos

## Context

**Inhaltliche Basis:**
Die App basiert auf dem freigegebenen CIA-Dokument "Analysis and Assessment of Gateway Process" (1983), das die wissenschaftlichen Grundlagen und Techniken der Gateway Experience des Monroe Institute beschreibt.

**Kernkonzepte aus dem Dokument:**
- Hemi-Sync: Gehirnwellen-Synchronisation durch binaurale Beats
- Focus-Level: Verschiedene Bewusstseinszustände (3, 10, 12, 15, 21)
- Frequency Following Response (FFR): Gehirn folgt externen Frequenzen
- Resonanz: Körper als kohärenter Oszillator bei ~7.5 Hz

**Technische Grundlagen für Audio:**
- Binaurale Beats: Unterschiedliche Frequenzen links/rechts erzeugen "Beat"
- Theta-Wellen (4-7 Hz): Für Focus 10 Zustand
- Stereokopfhörer erforderlich für binaurale Wirkung

**Zielgruppe:**
Menschen, die sich für Meditation, Bewusstseinserweiterung und die Gateway Experience interessieren — sowohl Anfänger als auch Fortgeschrittene in Meditationstechniken.

## Constraints

- **Framework**: Flutter — ermöglicht spätere iOS-Erweiterung
- **Offline**: Alle Audio-Dateien und Inhalte müssen lokal gespeichert sein
- **Play Store**: Muss Google Play Store Guidelines erfüllen
- **Audio**: Stereokopfhörer-Hinweis erforderlich für binaurale Beats
- **Sprache**: Deutsch und Englisch von Anfang an

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Flutter statt Kotlin nativ | Cross-Platform für spätere iOS-Erweiterung | — Pending |
| Eigene binaurale Beat-Generierung | Volle Kontrolle über Audio-Qualität, keine Lizenzprobleme | — Pending |
| Linear unlock statt freier Zugang | Strukturierte Progression wie im Original-Training | — Pending |
| Komplett kostenlos | Wissen soll frei zugänglich sein | — Pending |

---
*Last updated: 2026-01-12 after initialization*
