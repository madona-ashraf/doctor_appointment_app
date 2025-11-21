# إعداد Firebase للمشروع

## خطوات إعداد Firebase

### 1. إنشاء مشروع Firebase

1. انتقل إلى [Firebase Console](https://console.firebase.google.com/)
2. انقر على "إضافة مشروع" (Add Project)
3. أدخل اسم المشروع: `doctor_appointment_app`
4. اتبع التعليمات لإكمال إنشاء المشروع

### 2. إضافة تطبيق Android

1. في Firebase Console، انقر على أيقونة Android
2. أدخل Package Name: `com.example.doctor_appointment_app`
   - يمكنك التحقق من هذا في `android/app/build.gradle.kts` في `applicationId`
3. أدخل App nickname (اختياري)
4. انقر "Register app"
5. **حمّل ملف `google-services.json`**
6. ضع الملف في: `android/app/google-services.json`
7. اكمل باقي الخطوات (تم إعدادها بالفعل)

### 3. إضافة تطبيق iOS

1. في Firebase Console، انقر على أيقونة iOS
2. أدخل Bundle ID: `com.example.doctorAppointmentApp`
   - يمكنك التحقق من هذا في `ios/Runner.xcodeproj`
3. أدخل App nickname (اختياري)
4. انقر "Register app"
5. **حمّل ملف `GoogleService-Info.plist`**
6. ضع الملف في: `ios/Runner/GoogleService-Info.plist`
7. في Xcode، اضف الملف إلى Runner target

### 4. تفعيل Authentication

1. في Firebase Console، اذهب إلى **Authentication**
2. انقر على **Get Started**
3. في تبويب **Sign-in method**، فعّل **Email/Password**
4. انقر "Save"

### 5. إنشاء Firestore Database

1. في Firebase Console، اذهب إلى **Firestore Database**
2. انقر على **Create database**
3. اختر **Start in test mode** (للاختبار)
4. اختر موقع قاعدة البيانات
5. انقر "Enable"

### 6. تثبيت الحزم

قم بتشغيل الأمر التالي:

```bash
flutter pub get
```

### الطريقة البديلة: استخدام FlutterFire CLI (اختياري)

إذا كنت تريد استخدام FlutterFire CLI لتوليد `firebase_options.dart` تلقائياً:

1. تثبيت FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

2. تسجيل الدخول إلى Firebase:
```bash
flutterfire login
```

3. تهيئة المشروع:
```bash
flutterfire configure
```

4. سيتم إنشاء ملف `lib/firebase_options.dart` تلقائياً

5. قم بتحديث `lib/main.dart`:
```dart
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

**ملاحظة:** الطريقة الحالية تعمل بدون FlutterFire CLI وتكتشف الملفات تلقائياً.

### 7. تحديث قواعد Firestore (أمان)

في Firebase Console > Firestore Database > Rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Add more rules as needed for your collections
  }
}
```

## الملفات المطلوبة

تأكد من إضافة هذه الملفات:

- ✅ `android/app/google-services.json` - **مطلوب**
- ✅ `ios/Runner/GoogleService-Info.plist` - **مطلوب**

## ملاحظات

- لا ترفع ملفات `google-services.json` أو `GoogleService-Info.plist` إلى Git
- أضفهم إلى `.gitignore`:
  ```
  android/app/google-services.json
  ios/Runner/GoogleService-Info.plist
  ```

## الاختبار

بعد إضافة الملفات، قم بتشغيل:

```bash
flutter clean
flutter pub get
flutter run
```

## الدعم

إذا واجهت مشاكل:
1. تحقق من أن جميع الملفات في الأماكن الصحيحة
2. تأكد من أن Package Name/Bundle ID صحيح
3. أعد تشغيل التطبيق بعد إضافة الملفات
