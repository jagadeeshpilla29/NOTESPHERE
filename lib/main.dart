import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'core/utils/app_logger.dart';
import 'firebase_options.dart';
import 'injection/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppLogger.log('Firebase', 'Initializing Firebase app');
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  AppLogger.log(
    'Firebase',
    'Firebase initialized for project ${DefaultFirebaseOptions.currentPlatform.projectId}',
  );
  configureDependencies();
  runApp(const NoteSphereApp());
}
