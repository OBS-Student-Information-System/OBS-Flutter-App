// ignore_for_file: avoid_print
// This is a CLI build script — print() is the correct output mechanism here.

import 'dart:convert';
import 'dart:io';

void main() async {
  print('🚀 Starting App Configuration...');

  // 1. Read Tenant Config
  final configFile = File('assets/config/tenant.json');
  if (!configFile.existsSync()) {
    print('❌ Error: assets/config/tenant.json not found!');
    exit(1);
  }

  final configContent = await configFile.readAsString();
  final config = jsonDecode(configContent) as Map<String, dynamic>;
  final appConfig = config['app'] as Map<String, dynamic>?;

  if (appConfig == null) {
    print('❌ Error: "app" section missing in tenant.json');
    exit(1);
  }

  final appName = appConfig['name'] as String;
  final iconPath = appConfig['icon_path'] as String;

  print('📌 App Name: $appName');
  print('📌 Icon Path: $iconPath');

  // 2. Generate flutter_launcher_icons.yaml
  print('⚙️  Generating flutter_launcher_icons.yaml...');
  final iconsConfig = '''
flutter_launcher_icons:
  android: "ic_launcher"
  ios: true
  image_path: "$iconPath"
  min_sdk_android: 21 # android min sdk min:16, default 21
  web:
    generate: true
    image_path: "$iconPath"
    background_color: "#hex_code"
    theme_color: "#hex_code"
  windows:
    generate: true
    image_path: "$iconPath"
    icon_size: 48 # min:48, max:256, default: 48
  macos:
    generate: true
    image_path: "$iconPath"
''';

  await File('flutter_launcher_icons.yaml').writeAsString(iconsConfig);

  // 3. Run flutter_launcher_icons
  print('🎨 Generating Icons...');
  final result = await Process.run('dart', ['run', 'flutter_launcher_icons']);
  if (result.exitCode != 0) {
    print('❌ Icon generation failed:');
    print(result.stderr);
    // Don't exit, try to update name at least
  } else {
    print('✅ Icons generated successfully!');
  }

  // 4. Update Android Label
  print('🤖 Updating Android Label...');
  final manifestFile = File('android/app/src/main/AndroidManifest.xml');
  if (manifestFile.existsSync()) {
    var manifestContent = await manifestFile.readAsString();
    // Regex to find android:label="..."
    final labelRegex = RegExp(r'android:label="[^"]*"');
    if (labelRegex.hasMatch(manifestContent)) {
      manifestContent =
          manifestContent.replaceAll(labelRegex, 'android:label="$appName"');
      await manifestFile.writeAsString(manifestContent);
      print('✅ AndroidManifest.xml updated.');
    } else {
      print('⚠️  android:label not found in AndroidManifest.xml');
    }
  } else {
    print('❌ AndroidManifest.xml not found!');
  }

  // 5. Update iOS Display Name
  print('🍎 Updating iOS Display Name...');
  final plistFile = File('ios/Runner/Info.plist');
  if (plistFile.existsSync()) {
    final lines = await plistFile.readAsLines();
    final newLines = <String>[];
    bool keyFound = false;

    for (int i = 0; i < lines.length; i++) {
      newLines.add(lines[i]);
      if (lines[i].contains('<key>CFBundleDisplayName</key>')) {
        // Next line should be the string value
        if (i + 1 < lines.length && lines[i + 1].contains('<string>')) {
          newLines.add('	<string>$appName</string>');
          i++; // Skip the old value line
          keyFound = true;
          continue; // Already added the new line
        }
      }
    }

    if (keyFound) {
      await plistFile.writeAsString(newLines.join('\n'));
      print('✅ Info.plist updated.');
    } else {
      print('⚠️  CFBundleDisplayName not found in Info.plist');
    }
  } else {
    print('❌ Info.plist not found!');
  }

  print(
      '✨ Configuration Complete! Please run "flutter clean" before building.');
}
