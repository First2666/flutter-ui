$file = "c:\flutter-ui\lib\screens\search_screen.dart"
$content = Get-Content $file -Raw

# Add imports back
$content = "import '../theme/app_theme.dart';`nimport 'package:flutter/services.dart';`n" + $content

# Remove const from styles using AppTheme
$content = $content -replace "const TextStyle`(\s*color: AppTheme", "TextStyle(`$1"
$content = $content -replace "const BoxDecoration`(\s*color: AppTheme", "BoxDecoration(`$1"
$content = $content -replace "const Icon`(([^,]+),\s*color: AppTheme", "Icon(`$1, color: AppTheme"

Set-Content -Path $file -Value $content -Encoding UTF8
Write-Host "Done search_screen"
