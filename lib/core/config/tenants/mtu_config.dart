import 'package:flutter/material.dart';
import '../university_config.dart';

class MtuConfig extends UniversityConfig {
  @override
  String get name => "Malatya Turgut Özal Üniversitesi";
  @override
  String get id => "mtu";
  @override
  String get apiBaseUrl => "https://mtu-obs-backend.vercel.app/api";
  @override
  Color get primaryColor => const Color(0xFF800000);

  @override
  String get logoPath => 'assets/mtu/logo_horizontal.png';

  @override
  Color get secondaryColor =>
      const Color(0xFFFDB913); // Gold/Yellow (Bordo-Mavi or Bordo-Gold usually)
  // ...
}
