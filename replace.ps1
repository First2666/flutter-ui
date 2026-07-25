$files = @(
    "c:\flutter-ui\lib\screens\home_screen.dart",
    "c:\flutter-ui\lib\screens\search_screen.dart",
    "c:\flutter-ui\lib\screens\watchlist_screen.dart",
    "c:\flutter-ui\lib\widgets\movie_card.dart",
    "c:\flutter-ui\lib\base\bottom_nav_bar.dart"
)

foreach ($file in $files) {
    $content = Get-Content $file -Raw

    if ($file -match "home_screen.dart") {
        $content = $content -replace "import 'package:flutter/services.dart';`r?`n", ""
        $content = $content -replace "const Color\(0xFFE50914\)", "AppTheme.accent"
        $content = $content -replace "const Color\(0xFF0F172A\)", "AppTheme.primary"
        $content = $content -replace "const Color\(0xFF1E3A8A\)", "AppTheme.primary"
        $content = $content -replace "color: Colors.grey,`r?`n\s*fontSize: 14", "color: AppTheme.accent,`n                      fontSize: 14"
        $content = $content -replace "size: 14, color: Colors.grey", "size: 14, color: AppTheme.accent"
        $content = $content -replace "Colors.grey.shade600", "AppTheme.textMedium"
    }

    if ($file -match "search_screen.dart") {
        $content = $content -replace "import 'package:flutter/services.dart';`r?`n", ""
        $content = $content -replace "backgroundColor: Colors.white, // Match light theme", "backgroundColor: AppTheme.background,"
    }

    if ($file -match "watchlist_screen.dart") {
        $content = $content -replace "backgroundColor: Colors.white, // Match home screen light theme", "backgroundColor: AppTheme.background,"
        $content = $content -replace "import 'movie_detail_screen.dart';`r?`n", ""
        $content = $content -replace "Color\(0xFF2563EB\)", "AppTheme.accent"
    }

    if ($file -match "movie_card.dart") {
        $content = $content -replace "import 'package:flutter/services.dart';`r?`n", ""
        $content = $content -replace "final\s+WatchlistController\s+watchlistController\s*=\s*Get\.find\(\);`r?`n", ""
    }

    # Replace withOpacity with withValues(alpha: X)
    $content = [regex]::Replace($content, '\.withOpacity\((.*?)\)', '.withValues(alpha: $1)')

    # Replace colors
    $content = $content -replace "Colors.black12", "AppTheme.primary.withValues(alpha: 0.12)"
    $content = $content -replace "Colors.black26", "AppTheme.divider"
    $content = $content -replace "Colors.black54", "AppTheme.textMedium"
    $content = $content -replace "Colors.black87", "AppTheme.textDark"
    $content = $content -replace "Colors.black", "AppTheme.textDark"
    $content = $content -replace "Colors.white", "AppTheme.surface"
    $content = $content -replace "Colors.grey\.shade100", "AppTheme.surface"
    $content = $content -replace "Colors.grey\.shade200", "AppTheme.divider"
    $content = $content -replace "Colors.grey\.shade300", "AppTheme.divider"
    $content = $content -replace "Colors.grey\.shade400", "AppTheme.textLight"
    $content = $content -replace "Colors.grey\.shade500", "AppTheme.textMedium"
    $content = $content -replace "Colors.grey\.shade600", "AppTheme.textMedium"
    $content = $content -replace "Colors.grey", "AppTheme.textMedium"

    if ($file -match "home_screen.dart") {
        $content = $content -replace "color: AppTheme.textDark,`r?`n\s*shape: BoxShape.circle,`r?`n\s*border: Border.all\(color: AppTheme.surface, width: 4\),", "color: AppTheme.accent,`n                    shape: BoxShape.circle,`n                    border: Border.all(color: AppTheme.surface, width: 4),"
    }

    Set-Content -Path $file -Value $content -Encoding UTF8
}

Write-Host "Done"
