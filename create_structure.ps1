Write-Host "Creating Ayubovan Flutter project structure..."

# Create core directories
New-Item -ItemType Directory -Path "lib/core/constants" -Force
New-Item -ItemType Directory -Path "lib/core/di" -Force
New-Item -ItemType Directory -Path "lib/core/extensions" -Force
New-Item -ItemType Directory -Path "lib/core/network" -Force
New-Item -ItemType Directory -Path "lib/core/theme" -Force
New-Item -ItemType Directory -Path "lib/core/utils" -Force

# Create data directories
New-Item -ItemType Directory -Path "lib/data/datasources/remote" -Force
New-Item -ItemType Directory -Path "lib/data/datasources/local" -Force
New-Item -ItemType Directory -Path "lib/data/models" -Force
New-Item -ItemType Directory -Path "lib/data/repositories" -Force

# Create domain directories
New-Item -ItemType Directory -Path "lib/domain/entities" -Force
New-Item -ItemType Directory -Path "lib/domain/repositories" -Force
New-Item -ItemType Directory -Path "lib/domain/usecases" -Force

# Create presentation directories
New-Item -ItemType Directory -Path "lib/presentation/providers" -Force
New-Item -ItemType Directory -Path "lib/presentation/routes" -Force
New-Item -ItemType Directory -Path "lib/presentation/screens/auth" -Force
New-Item -ItemType Directory -Path "lib/presentation/screens/profile" -Force
New-Item -ItemType Directory -Path "lib/presentation/screens/listings" -Force
New-Item -ItemType Directory -Path "lib/presentation/screens/reviews" -Force
New-Item -ItemType Directory -Path "lib/presentation/screens/admin" -Force
New-Item -ItemType Directory -Path "lib/presentation/screens/common" -Force
New-Item -ItemType Directory -Path "lib/presentation/widgets" -Force

# Create assets and test directories
New-Item -ItemType Directory -Path "assets/images" -Force
New-Item -ItemType Directory -Path "assets/fonts" -Force
New-Item -ItemType Directory -Path "test" -Force

# Create essential starter files
# Core constants
$constantsContent = @'
class AppConstants {
  static const String appName = 'Ayubovan';
  static const String baseUrl = 'https://your-api-url.com';
  // Add other constants as needed
}
'@
Set-Content -Path "lib/core/constants/app_constants.dart" -Value $constantsContent

# Main.dart file
$mainContent = @'
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ayubovan',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Ayubovan App Structure Ready!'),
        ),
      ),
    );
  }
}
'@
Set-Content -Path "lib/main.dart" -Value $mainContent

Write-Host "Project structure created successfully!"
Write-Host "Essential files:"
Write-Host "- lib/core/constants/app_constants.dart"
Write-Host "- lib/main.dart"
Write-Host ""
Write-Host "Next steps:"
Write-Host "1. Add your dependencies to pubspec.yaml"
Write-Host "2. Run 'flutter pub get'"
Write-Host "3. Start implementing your features!"

Read-Host -Prompt "Press Enter to continue"