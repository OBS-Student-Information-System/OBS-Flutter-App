import 'package:flutter/material.dart';

// Bu bir "Sözleşme"dir. Sisteme eklenecek her üniversite 
// bu bilgileri sağlamak zorundadır.
abstract class UniversityConfig {
  String get name;                // Örn: "Malatya Turgut Özal Üniversitesi"
  String get id;                  // Örn: "mtu"
  String get apiBaseUrl;          // Örn: "https://mtu-obs-backend.vercel.app/api"
  Color get primaryColor;         // Üniversitenin ana rengi
  Color get secondaryColor;
  String get logoPath;            // Assets içindeki logo yolu
  
  // İleride buraya "hasFoodMenu", "hasBusSchedule" gibi 
  // özellik açıp kapama bayrakları da ekleyebiliriz (Feature Flagging).
  bool get hasFoodMenu => true; 
}