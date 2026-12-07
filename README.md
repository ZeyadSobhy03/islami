<div align="center">

<img src="photos/photo_13_2026-07-11_19-47-31.jpg" alt="Islami splash screen with a gold logo on a dark background" width="200">

# Islami

**Quran, hadith, azkar and prayer times in one Arabic-first app.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.7.2-0175C2?logo=dart&logoColor=white)

[Features](#features) • [Screenshots](#screenshots) • [Getting started](#getting-started) • [Project structure](#project-structure)

</div>

---

## About

Islami is a Flutter app for everyday Islamic reading and worship. It has an Arabic interface with a dark and gold theme.

## Features

| | Feature | What you can do |
| :---: | --- | --- |
| 📖 | **Quran** | Browse and search surahs, read verses in Arabic, and return to a recently read surah |
| 📜 | **Hadith** | Browse hadith and open the full text with its source details |
| 🤲 | **Azkar and duas** | Read morning, evening, sleep and prayer azkar, plus Quranic and prophets' duas |
| 📿 | **Tasbeeh** | Count your dhikr with a digital counter |
| 🕌 | **Prayer times** | View the daily prayer schedule and the Qibla direction |
| 🎧 | **Audio** | Browse Quran reciters and listen to radio stations |

## Screenshots

### Quran

<table>
  <tr>
    <td align="center" width="25%"><img src="photos/photo_1_2026-07-11_19-47-31.jpg" alt="Quran home with a recently read surah" width="200"><br><sub><b>Home with recent surah</b></sub></td>
    <td align="center" width="25%"><img src="photos/photo_14_2026-07-11_19-47-31.jpg" alt="Quran home with search field and surah list" width="200"><br><sub><b>Home and search</b></sub></td>
    <td align="center" width="25%"><img src="photos/photo_12_2026-07-11_19-47-31.jpg" alt="Surah list with names and verse counts" width="200"><br><sub><b>Surah list</b></sub></td>
    <td align="center" width="25%"><img src="photos/photo_11_2026-07-11_19-47-31.jpg" alt="Reading verses from Al-Baqarah" width="200"><br><sub><b>Reading view</b></sub></td>
  </tr>
</table>

### Hadith

<table>
  <tr>
    <td align="center" width="50%"><img src="photos/photo_10_2026-07-11_19-47-31.jpg" alt="Featured hadith card on a decorative background" width="200"><br><sub><b>Hadith card</b></sub></td>
    <td align="center" width="50%"><img src="photos/photo_8_2026-07-11_19-47-31.jpg" alt="Hadith text with its source and reference" width="200"><br><sub><b>Hadith detail</b></sub></td>
  </tr>
</table>

### Azkar and tasbeeh

<table>
  <tr>
    <td align="center" width="25%"><img src="photos/photo_2_2026-07-11_19-47-31.jpg" alt="Grid of azkar and dua categories" width="200"><br><sub><b>Categories</b></sub></td>
    <td align="center" width="25%"><img src="photos/photo_3_2026-07-11_19-47-31.jpg" alt="Morning azkar cards with repetition counters" width="200"><br><sub><b>Morning azkar</b></sub></td>
    <td align="center" width="25%"><img src="photos/photo_9_2026-07-11_19-47-31.jpg" alt="Tasbeeh counter with a displayed dhikr" width="200"><br><sub><b>Tasbeeh</b></sub></td>
    <td align="center" width="25%"><img src="photos/photo_15_2026-07-11_19-47-31.jpg" alt="Tasbeeh counter showing the current count" width="200"><br><sub><b>Tasbeeh in use</b></sub></td>
  </tr>
</table>

### Prayer times

<table>
  <tr>
    <td align="center" width="50%"><img src="photos/photo_4_2026-07-11_19-47-31.jpg" alt="Prayer schedule with azkar shortcuts" width="200"><br><sub><b>Times and azkar shortcuts</b></sub></td>
    <td align="center" width="50%"><img src="photos/photo_6_2026-07-11_19-47-31.jpg" alt="Prayer times with Gregorian and Hijri dates" width="200"><br><sub><b>Daily schedule with dates</b></sub></td>
  </tr>
</table>

### Audio

<table>
  <tr>
    <td align="center" width="50%"><img src="photos/photo_5_2026-07-11_19-47-31.jpg" alt="List of Quran reciters with playback controls" width="200"><br><sub><b>Reciters</b></sub></td>
    <td align="center" width="50%"><img src="photos/photo_7_2026-07-11_19-47-31.jpg" alt="Quran radio stations with play and volume controls" width="200"><br><sub><b>Radio</b></sub></td>
  </tr>
</table>



## Project structure

```text
islami/
├── lib/           # App code: screens and logic
├── assets/        # Images, icons, Quran and hadith text, Arabic font
├── photos/        # Screenshots used in this README
└── pubspec.yaml   # Dependencies and project configuration
```

## Built with

- [Flutter](https://flutter.dev) and [Dart](https://dart.dev)
- Packages for audio playback, local notifications, location, state management and local storage

## Contributing

Suggestions and fixes are welcome. Open an issue to discuss a change, or submit a pull request.