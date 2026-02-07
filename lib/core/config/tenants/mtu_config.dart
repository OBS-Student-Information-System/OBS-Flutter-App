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
  // TODO: implement logoPath
  String get logoPath => throw UnimplementedError();

  @override
  // TODO: implement secondaryColor
  Color get secondaryColor => throw UnimplementedError(); // Bordo
  // ...
}
