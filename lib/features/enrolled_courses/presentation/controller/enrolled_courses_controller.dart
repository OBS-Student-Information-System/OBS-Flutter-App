import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Selected term for Enrolled Courses screen (null = backend default).
final enrolledSelectedTermProvider = StateProvider<String?>((ref) => null);
