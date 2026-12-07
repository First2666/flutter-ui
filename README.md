# 🎬 Movie Streaming - Flutter UI (MovieFlix)

แอปพลิเคชันสตรีมมิ่งภาพยนตร์บนมือถือ พัฒนาด้วย **Flutter & Dart** โดยเน้นการออกแบบ UI/UX ที่ทันสมัยสไตล์สตรีมมิ่งแพลตฟอร์ม รองรับการค้นหาภาพยนตร์ การจัดการรายการโปรด (Watchlist) และระบบเล่นวิดีโอภายในแอป

## ✨ ฟีเจอร์หลัก (Key Features)

- **หน้าแรกและรายการแนะนำ (Home & Top 10):** แสดงรายการภาพยนตร์ยอดนิยม (`TopTenCard`), ดูต่อ (`ContinueWatchingCard`), และรายการภาพยนตร์สไตล์สตรีมมิ่ง (`NetflixMovieCard`)
- **หน้ารายละเอียดภาพยนตร์ (Movie Detail):** แสดงรายละเอียด เรื่องย่อ และปุ่มเพิ่ม/ลบออกจากรายการโปรด
- **ระบบค้นหา (Search):** ค้นหาภาพยนตร์ได้อย่างรวดเร็ว
- **รายการโปรด (Watchlist):** จัดการรายการหนังที่บันทึกไว้ด้วย State Management ผ่าน **GetX** (`WatchlistController`)
- **เครื่องเล่นวิดีโอ (Video Player):** รองรับการเล่นวิดีโอพร้อมแถบควบคุมด้วย `video_player` และ `chewie`
- **แถบนำทางและดีไซน์ UI:** Custom Curved Bottom Navigation Bar, Glassmorphism Buttons และ Shimmer Loading Effect

## 🛠️ เทคโนโลยีที่ใช้ (Tech Stack)

- **Framework:** Flutter (Dart SDK `^3.12`)
- **State Management:** GetX (`get`)
- **Video Playback:** `video_player`, `chewie`
- **UI & Styling:** `flutter_screenutil`, `google_fonts`, `curved_navigation_bar`, `shimmer`

## 📁 โครงสร้างโปรเจกต์ (Project Structure)

```text
lib/
├── main.dart                     # จุดเริ่มต้นของแอปพลิเคชัน
├── base/
│   └── bottom_nav_bar.dart       # แถบนำทางหลักด้านล่าง
├── controllers/
│   └── watchlist_controller.dart # จัดการสถานะ Watchlist ด้วย GetX
├── theme/
│   └── app_theme.dart            # ธีมสีและสไตล์ของแอป
├── screens/
│   ├── splash_screen.dart        # หน้า Splash เปิดแอป
│   ├── home_screen.dart          # หน้าหลัก
│   ├── search_screen.dart        # หน้าค้นหาภาพยนตร์
│   ├── movie_list_screen.dart    # หน้ารวมรายการภาพยนตร์
│   ├── movie_detail_screen.dart  # หน้ารายละเอียดภาพยนตร์
│   ├── watchlist_screen.dart     # หน้ารายการโปรด
│   ├── video_player_screen.dart  # หน้าเล่นวิดีโอ
│   └── profile_screen.dart       # หน้าโปรไฟล์ผู้ใช้
└── widgets/                      # คอมโพเนนต์ UI (Cards, Curved Nav Bar, Glass Button)
```

## 🚀 วิธีติดตั้งและรันโปรเจกต์ (Getting Started)

1. **โคลนโปรเจกต์**
   ```bash
   git clone https://github.com/First2666/flutter-ui.git
   cd flutter-ui
   ```
2. **ติดตั้ง Dependencies**
   ```bash
   flutter pub get
   ```
3. **สั่งรันแอปพลิเคชัน**
   ```bash
   flutter run
   ```

## 👤 ผู้พัฒนา (Author)
- **Supharoek Totanakan** — [GitHub: @First2666](https://github.com/First2666)