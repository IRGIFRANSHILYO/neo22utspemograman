NeoDash Dark Edition - Flutter Demo

Features:
- Login (username: admin, password: 1234 by default)
- Dashboard with banner, menu, data list, and account card
- Data input page (Nama, Umur, Alamat) saved in-memory and shown on Dashboard
- Settings page to change Name and Password (changes reflected on Dashboard)
- Profile page showing avatar and user info
- No external packages to minimize pub get time (only cupertino_icons)

How to run:
1. Extract the folder and open it in VS Code / Android Studio.
2. Run: flutter pub get
3. Run: flutter run

Notes:
- Data is stored in memory (AppState.dataList). Restart app will clear data.
- To login use: username 'admin' and password '1234' (or change password in Settings).
