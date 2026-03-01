// ignore_for_file: avoid_print
// This is a CLI build script — print() is the correct output mechanism here.

import 'dart:convert';
import 'dart:io';

/// Usage:
///   dart run scripts/configure_app.dart --tenant=mtu
///   dart run scripts/configure_app.dart              (uses existing assets/config/tenant.json)
///
/// When --tenant is provided, copies from ../OBS-Configs/tenants/<tenant>.json
/// and adds the 'app' section for Flutter-specific build configuration.
void main(List<String> args) async {
  print('Starting App Configuration...');

  final tenantArg = _parseArg(args, 'tenant');

  if (tenantArg != null) {
    await _copyTenantConfig(tenantArg);
  }

  final configFile = File('assets/config/tenant.json');
  if (!configFile.existsSync()) {
    print('Error: assets/config/tenant.json not found!');
    print('Run with --tenant=<id> to copy from OBS-Configs.');
    exit(1);
  }

  final configContent = await configFile.readAsString();
  final config = jsonDecode(configContent) as Map<String, dynamic>;
  final appConfig = config['app'] as Map<String, dynamic>?;

  if (appConfig == null) {
    print('Error: "app" section missing in tenant.json');
    print('Add an "app" section with "name" and "icon_path" fields.');
    exit(1);
  }

  final appName = appConfig['name'] as String;
  final iconPath = appConfig['icon_path'] as String;

  print('  Tenant ID: ${config['tenant_id']}');
  print('  App Name: $appName');
  print('  Icon Path: $iconPath');

  // Generate flutter_launcher_icons.yaml
  print('Generating flutter_launcher_icons.yaml...');
  final iconsConfig = '''
flutter_launcher_icons:
  android: "ic_launcher"
  ios: true
  image_path: "$iconPath"
  min_sdk_android: 21
  web:
    generate: true
    image_path: "$iconPath"
  windows:
    generate: true
    image_path: "$iconPath"
    icon_size: 48
  macos:
    generate: true
    image_path: "$iconPath"
''';

  await File('flutter_launcher_icons.yaml').writeAsString(iconsConfig);

  // Run flutter_launcher_icons
  print('Generating Icons...');
  final result = await Process.run('dart', ['run', 'flutter_launcher_icons']);
  if (result.exitCode != 0) {
    print('Icon generation failed:');
    print(result.stderr);
  } else {
    print('Icons generated successfully!');
  }

  // Update Android Label
  print('Updating Android Label...');
  final manifestFile = File('android/app/src/main/AndroidManifest.xml');
  if (manifestFile.existsSync()) {
    var manifestContent = await manifestFile.readAsString();
    final labelRegex = RegExp(r'android:label="[^"]*"');
    if (labelRegex.hasMatch(manifestContent)) {
      manifestContent =
          manifestContent.replaceAll(labelRegex, 'android:label="$appName"');
      await manifestFile.writeAsString(manifestContent);
      print('AndroidManifest.xml updated.');
    } else {
      print('Warning: android:label not found in AndroidManifest.xml');
    }
  }

  // Update iOS Display Name
  print('Updating iOS Display Name...');
  final plistFile = File('ios/Runner/Info.plist');
  if (plistFile.existsSync()) {
    final lines = await plistFile.readAsLines();
    final newLines = <String>[];
    bool keyFound = false;

    for (int i = 0; i < lines.length; i++) {
      newLines.add(lines[i]);
      if (lines[i].contains('<key>CFBundleDisplayName</key>')) {
        if (i + 1 < lines.length && lines[i + 1].contains('<string>')) {
          newLines.add('\t<string>$appName</string>');
          i++;
          keyFound = true;
          continue;
        }
      }
    }

    if (keyFound) {
      await plistFile.writeAsString(newLines.join('\n'));
      print('Info.plist updated.');
    }
  }

  print('Configuration complete. Run "flutter clean" before building.');
}

/// Copies tenant config from OBS-Configs and adds Flutter-specific 'app' section.
Future<void> _copyTenantConfig(String tenantId) async {
  final sourcePath = '../OBS-Configs/tenants/$tenantId.json';
  final sourceFile = File(sourcePath);

  if (!sourceFile.existsSync()) {
    print('Error: Config file not found at $sourcePath');
    print('Available tenants:');
    final dir = Directory('../OBS-Configs/tenants');
    if (dir.existsSync()) {
      for (final f in dir.listSync()) {
        if (f.path.endsWith('.json')) {
          print('  - ${f.uri.pathSegments.last.replaceAll('.json', '')}');
        }
      }
    }
    exit(1);
  }

  print('Copying config for tenant: $tenantId');

  final content = await sourceFile.readAsString();
  final config = jsonDecode(content) as Map<String, dynamic>;

  // Add Flutter-specific 'app' section if missing
  if (!config.containsKey('app')) {
    final institution = config['institution'] as Map<String, dynamic>? ?? {};
    final nameShort = institution['name_short'] as String? ?? tenantId.toUpperCase();
    config['app'] = {
      'name': '$nameShort OBS',
      'icon_path': 'assets/$tenantId/logo_square.png',
    };
    print('  Added "app" section: name="${config['app']['name']}"');
  }

  final targetDir = Directory('assets/config');
  if (!targetDir.existsSync()) {
    targetDir.createSync(recursive: true);
  }

  final targetFile = File('assets/config/tenant.json');
  final encoder = const JsonEncoder.withIndent('    ');
  await targetFile.writeAsString(encoder.convert(config));
  print('  Config written to assets/config/tenant.json');
}

String? _parseArg(List<String> args, String name) {
  for (final arg in args) {
    if (arg.startsWith('--$name=')) {
      return arg.substring('--$name='.length);
    }
  }
  return null;
}
