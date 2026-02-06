# 📍 Flutter OpenStreetMap Location Tracker

แอปพลิเคชันมือถือที่พัฒนาด้วย **Flutter** สำหรับแสดงแผนที่ OpenStreetMap และตำแหน่งปัจจุบันของผู้ใช้งาน พร้อมแสดงค่าความแม่นยำของตำแหน่ง (Location Accuracy Radius) และสามารถเปลี่ยนรูปแบบการแสดงผลของแผนที่ได้

---

## 🎓 วัตถุประสงค์ของโครงการ

โครงการนี้ถูกพัฒนาขึ้นเพื่อใช้ประกอบการศึกษาเกี่ยวกับ

- การพัฒนา Mobile Application ด้วย Flutter
- การใช้งาน OpenStreetMap (OSM)
- การเข้าถึงตำแหน่ง GPS ของอุปกรณ์
- การทำงานร่วมกับ Flutter Map Library
- การจัดการ Permission ในระบบ Android / iOS

---

## ✨ คุณสมบัติของโปรแกรม (Features)

✅ แสดงแผนที่ OpenStreetMap  
✅ แสดงตำแหน่งปัจจุบันของผู้ใช้งาน  
✅ แสดง Marker ตำแหน่งผู้ใช้  
✅ แสดงวงกลมรัศมีความแม่นยำของ GPS  
✅ ปุ่มอัปเดตตำแหน่งแบบ Real-Time  
✅ ปุ่มเปลี่ยนรูปแบบแผนที่ (Custom Map Layer)  
✅ รองรับ Material Design UI  

---

## 📱 ตัวอย่างการทำงานของระบบ

โปรแกรมจะทำงานตามขั้นตอนดังนี้

1. ตรวจสอบการเปิดใช้งาน GPS
2. ขอสิทธิ์เข้าถึงตำแหน่งผู้ใช้
3. ดึงข้อมูล Latitude และ Longitude
4. แสดงตำแหน่งผู้ใช้บนแผนที่
5. แสดงวงกลมแสดงค่าความแม่นยำของตำแหน่ง
6. ผู้ใช้สามารถเปลี่ยนรูปแบบแผนที่ได้

---

## 🧰 เทคโนโลยีที่ใช้

- Flutter
- Dart
- OpenStreetMap
- Flutter Map Package
- Geolocator Package
- LatLong2 Package

---

## 📦 Dependencies ที่ใช้

```yaml
flutter_map
latlong2
geolocator