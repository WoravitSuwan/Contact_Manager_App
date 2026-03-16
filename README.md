# Contact Manager App

## ชื่อโจทย์
แอปจัดการรายชื่อผู้ติดต่อ

## ชื่อผู้จัดทำ
นายวรวิทย์ สุวรรณ

## รายละเอียดฟังก์ชัน
- เพิ่มรายชื่อ
- แก้ไขรายชื่อ
- ลบรายชื่อ
- ค้นหารายชื่อ
- กรองตามกลุ่ม
- Dashboard แสดงจำนวนรายชื่อ

## โครงสร้างฐานข้อมูล
Table: contacts

id INTEGER PRIMARY KEY
name TEXT
phone TEXT
email TEXT
groupName TEXT
status TEXT
note TEXT

## Package ที่ใช้
- provider
- sqflite
- path_provider

## Screenshots

### Home Screen
![Home](screenshots/home.png)

### Add Contact
![Add](screenshots/Add.png)

### Edit Contact
![Edit](screenshots/Edit.png)

### Dropdown Group
![Dropdown](screenshots/Dropdawn.png)

### Notification
![Notifier](screenshots/Notifier.png)

----------------------

## วิธีรันโปรเจค
flutter pub get
flutter run

## Download APK
apk/app-release.apk
