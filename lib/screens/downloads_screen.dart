import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  final List<Map<String, dynamic>> _mockDownloads = const [
    {
      'title': 'The Dark Knight',
      'image': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&q=80',
      'size': '2.4 GB',
      'episodes': '1 ตอน',
      'status': 'ดาวน์โหลดเสร็จสมบูรณ์',
      'progress': 1.0,
    },
    {
      'title': 'Stranger Things (SS4)',
      'image': 'https://images.unsplash.com/photo-1618641986557-1ecd230959aa?w=400&q=80',
      'size': '1.2 GB',
      'episodes': '2 ตอน',
      'status': 'กำลังดาวน์โหลด... 75%',
      'progress': 0.75,
    },
    {
      'title': 'Inception',
      'image': 'https://images.unsplash.com/photo-1440404653325-ab127d49abc1?w=400&q=80',
      'size': '1.8 GB',
      'episodes': '1 ตอน',
      'status': 'ดาวน์โหลดเสร็จสมบูรณ์',
      'progress': 1.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'การดาวน์โหลดของฉัน',
          style: TextStyle(
            color: AppTheme.textDark,
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Storage: 15 GB / 64 GB used',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textMedium,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: 15 / 64,
                  backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
                  borderRadius: BorderRadius.circular(4),
                  minHeight: 6,
                ),
              ],
            ),
          ),
          Expanded(
            child: _mockDownloads.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.download_done_rounded,
                          size: 80,
                          color: AppTheme.textLight,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'ไม่มีรายการดาวน์โหลด',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'ภาพยนตร์และซีรีส์ที่คุณดาวน์โหลดจะแสดงที่นี่',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textLight,
                          ),
                        ),
                      ],
                    ),
                  )
                : CustomScrollView(
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => _buildDownloadCard(context, _mockDownloads[index]),
                            childCount: _mockDownloads.length,
                          ),
                        ),
                      ),
                      const SliverToBoxAdapter(
                        child: SizedBox(height: 100),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadCard(BuildContext context, Map<String, dynamic> item) {
    final isCompleted = item['progress'] == 1.0;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            // Play action
          },
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Premium Thumbnail with Overlays
                Container(
                  width: 130,
                  height: 85,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          item['image'] as String,
                          fit: BoxFit.cover,
                        ),
                        // Dark overlay for contrast
                        Container(
                          color: AppTheme.primary.withValues(alpha: 0.2),
                        ),
                        // Icon overlay (Play or Download progress)
                        Center(
                          child: isCompleted 
                            ? Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppTheme.surface.withValues(alpha: 0.25),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppTheme.surface.withValues(alpha: 0.5), width: 1),
                                ),
                                child: const Icon(Icons.play_arrow_rounded, color: AppTheme.surface, size: 24),
                              )
                            : Stack(
                                alignment: Alignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    value: item['progress'] as double,
                                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.surface),
                                    backgroundColor: AppTheme.surface.withValues(alpha: 0.3),
                                    strokeWidth: 3,
                                  ),
                                  const Icon(Icons.pause_rounded, color: AppTheme.surface, size: 18),
                                ],
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Detailed Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item['title'] as String,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.textDark,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['status'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: isCompleted ? AppTheme.success : AppTheme.accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.hd_rounded, size: 14, color: AppTheme.textLight),
                          const SizedBox(width: 4),
                          Text(
                            item['size'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textMedium,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            '•',
                            style: TextStyle(color: AppTheme.textLight),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            item['episodes'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textMedium,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // More options icon
                IconButton(
                  icon: const Icon(Icons.more_vert_rounded),
                  color: AppTheme.textLight,
                  onPressed: () {
                    HapticFeedback.selectionClick();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
