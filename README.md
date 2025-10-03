# TaskMate

TaskMate adalah aplikasi manajemen catatan Android. Aplikasi ini mendukung autentikasi pengguna menggunakan Firebase Authentication, Push Notification, state management dengan Cubit, dan operasi CRUD manajemen catatan.

## 🚀 Instalasi Aplikasi

#### 1. Clone repository atau buat project atau extract file zip program

```bash
flutter create --no-pub --project-name task_mate task_mate
cd task_mate
```
#### 2. Install dependencies
```bash
flutter pub get
```
#### 3. Jalankan program
```bash
flutter run
```
#### Untuk menjalankan program melalui perangkat fisik
```bash
flutter run -d [device ID]
```
#### Untuk melihat device ID
```bash
flutter devices
```
## 📦 Dependencies
#### Dependency Firebase
- firebase_core: ^2.32.0 - Firebase
- firebase_auth: ^4.17.8 - Firebase Authentication untuk autentikasi pengguna
- cloud_firestore: ^4.7.1 - Firebase Firestore untuk database
- firebase_messaging: ^14.9.4 - Firebase Cloud Messaging untuk Push Notification

#### Tambahan Dependency
- google_sign_in: ^6.2.1 - Google Sign-In
- flutter_local_notifications: ^19.4.2 - Local Notifikasi untuk Push Notification

#### Dependency Bloc
- flutter_bloc: ^9.1.1 - Flutter Bloc