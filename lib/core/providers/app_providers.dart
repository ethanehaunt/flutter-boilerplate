import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// TODO: Phase 1.11 - Add domain providers (currentUser, exams, attempts, etc.)

final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);
