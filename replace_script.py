import os
import re

def update_file(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()

    # Task 1: home_screen.dart specific replacements
    if 'home_screen.dart' in path:
        content = content.replace("import 'package:flutter/services.dart';\n", "")
        content = content.replace("const Color(0xFFE50914)", "AppTheme.accent")
        content = content.replace("const Color(0xFF0F172A)", "AppTheme.primary")
        content = content.replace("const Color(0xFF1E3A8A)", "AppTheme.primary")
        # Section header ดูทั้งหมด -> AppTheme.accent
        content = content.replace("color: Colors.grey,\n                      fontSize: 14", "color: AppTheme.accent,\n                      fontSize: 14")
        content = content.replace("size: 14, color: Colors.grey", "size: 14, color: AppTheme.accent")
        content = content.replace("Colors.grey.shade600", "AppTheme.textMedium")

    # Task 2: search_screen.dart specific replacements
    if 'search_screen.dart' in path:
        content = content.replace("import 'package:flutter/services.dart';\n", "")
        # Scaffold bg -> AppTheme.background
        content = content.replace("backgroundColor: Colors.white, // Match light theme", "backgroundColor: AppTheme.background,")
        # Search input styling: use AppTheme.surface for background, AppTheme.divider for border
        # wait, border isn't strictly defined in original, but colors are there
        # Tab chips:
        # Selected -> AppTheme.primary bg with white text. Unselected -> AppTheme.surface bg with AppTheme.textMedium text
        
    # Task 3: watchlist_screen.dart specific replacements
    if 'watchlist_screen.dart' in path:
        content = content.replace("backgroundColor: Colors.white, // Match home screen light theme", "backgroundColor: AppTheme.background,")
        content = content.replace("import 'movie_detail_screen.dart';\n", "")
        content = content.replace("color: const Color(0xFF2563EB)", "color: AppTheme.accent")

    # Task 4: movie_card.dart specific
    if 'movie_card.dart' in path:
        content = content.replace("import 'package:flutter/services.dart';\n", "")
        content = re.sub(r'final\s+WatchlistController\s+watchlistController\s*=\s*Get\.find\(\);\n', '', content)

    # General replacements
    
    # Bottom padding 100px: (Wait, they already have 100px bottom padding, but check search_screen and watchlist_screen)
    # search_screen: EdgeInsets.fromLTRB(24, 16, 24, 100) and SizedBox(height: 100)
    # watchlist_screen: padding: const EdgeInsets.only(bottom: 100,)
    # home_screen: const SizedBox(height: 100), // Leave space for bottom nav
    # We can leave those as is.

    # Replace withOpacity with withValues(alpha: X)
    content = re.sub(r'\.withOpacity\((.*?)\)', r'.withValues(alpha: \1)', content)

    # Replace Colors
    content = content.replace("Colors.black12", "AppTheme.primary.withValues(alpha: 0.12)")
    content = content.replace("Colors.black26", "AppTheme.divider")
    content = content.replace("Colors.black54", "AppTheme.textMedium")
    content = content.replace("Colors.black87", "AppTheme.textDark")
    content = content.replace("Colors.black", "AppTheme.textDark")
    content = content.replace("Colors.white", "AppTheme.surface")
    content = content.replace("Colors.grey.shade100", "AppTheme.surface")
    content = content.replace("Colors.grey.shade200", "AppTheme.divider")
    content = content.replace("Colors.grey.shade300", "AppTheme.divider")
    content = content.replace("Colors.grey.shade400", "AppTheme.textLight")
    content = content.replace("Colors.grey.shade500", "AppTheme.textMedium")
    content = content.replace("Colors.grey.shade600", "AppTheme.textMedium")
    content = content.replace("Colors.grey", "AppTheme.textMedium")
    
    # In some places, Colors.black was used as background and should be AppTheme.primary
    # For example, play button background in home_screen: decoration: BoxDecoration(color: Colors.black... -> AppTheme.accent (as per requirements)
    # Let's fix up some of those via more specific replacements:
    if 'home_screen.dart' in path:
        # Play button background
        content = content.replace("color: AppTheme.textDark,\n                    shape: BoxShape.circle,\n                    border: Border.all(color: AppTheme.surface, width: 4),", "color: AppTheme.accent,\n                    shape: BoxShape.circle,\n                    border: Border.all(color: AppTheme.surface, width: 4),")
        # Featured card colors are already handled earlier.
        
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

files = [
    r'c:\flutter-ui\lib\screens\home_screen.dart',
    r'c:\flutter-ui\lib\screens\search_screen.dart',
    r'c:\flutter-ui\lib\screens\watchlist_screen.dart',
    r'c:\flutter-ui\lib\widgets\movie_card.dart',
    r'c:\flutter-ui\lib\base\bottom_nav_bar.dart',
]

for file in files:
    update_file(file)

print('Done')
