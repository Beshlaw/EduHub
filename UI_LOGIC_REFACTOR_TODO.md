# خطة مهام نقل اللوجيك من
UI

ده ملف مهام
TODO

علشان نقل اللوجيك من أماكن العرض لمكانها الصحيح.

---

## المهام

- [ ] **1) نقل منطق اللغة والإعدادات من الواجهة**
  - الهدف: منع الوصول المباشر إلى التخزين المحلي داخل عناصر العرض.
  - الملفات:
    - `lib\my_app.dart`
    - `lib\features\home\view\widgets\home_app_bar.dart`
    - `lib\core\widgets\language_floating_button.dart`
  - النقل إلى:
    - `ViewModel`
    - `Service`
    - `AppPreferences`

- [ ] **2) توحيد قرارات التنقل بعد العمليات**
  - الهدف: التنقل يحصل من خلال حالة واضحة بدل استدعاء مباشر داخل الواجهة.
  - الملفات:
    - `lib\features\auth\view\widgets\login_form.dart`
    - `lib\features\auth\view\widgets\signup_body_builder.dart`
    - `lib\features\splash\view\pages\splash_screen.dart`
    - `lib\features\profile\view\widgets\personal_information_form.dart`
  - النقل إلى:
    - `ViewModel state`
    - `BlocListener`

- [ ] **3) استخراج بيانات ومنطق الكويز من الشاشة**
  - الهدف: فصل بيانات الأسئلة عن طبقة العرض.
  - الملفات:
    - `lib\features\quizzes\view\pages\quizzes_questions_screen.dart`
  - النقل إلى:
    - `Repository`
    - `Service`
    - `QuizCubit`

- [ ] **4) نقل حالة اختيار طول الملخص إلى طبقة الحالة**
  - الهدف: ربط الاختيار بمنطق إنشاء الملخص بدل حالة محلية داخل الواجهة.
  - الملفات:
    - `lib\features\smart_summaries\view\pages\smart_summaries_screen.dart`
  - النقل إلى:
    - `SmartSummaries ViewModel`

- [ ] **5) فصل الموديلات عن التنقل**
  - الهدف: الموديل يبقى بيانات فقط بدون دوال تنقل.
  - الملفات:
    - `lib\core\constants\helpers.dart`
    - `lib\features\home\model\ai_services_model.dart`
  - النقل إلى:
    - `View`
    - `ViewModel`

- [ ] **6) إعادة تنظيم فلو نسيان كلمة المرور**
  - الهدف: كل خطوة تعتمد على حالة عملية واضحة (تحقق، نجاح، فشل).
  - الملفات:
    - `lib\features\forgot_password\view\pages\forget_password_screen.dart`
  - النقل إلى:
    - `ForgetPasswordCubit`

- [ ] **7) ربط إجابات الأسئلة بحالة حقيقية**
  - الهدف: إزالة القيم الثابتة وربط الإجابة بالحالة.
  - الملفات:
    - `lib\features\quizzes\view\widgets\question_container.dart`
  - النقل إلى:
    - `Quiz ViewModel state`

- [ ] **8) الحفاظ على الملفات الجيدة كما هي**
  - الهدف: عدم تعديل الأجزاء المفصولة صح إلا عند الحاجة.
  - ملفات جيدة:
    - `lib\features\auth\viewmodel\signup\signup_navigator_counter_cubit.dart`
    - `lib\features\quizzes\viewmodel\timer\cubit\timer_cubit.dart`

---

## ترتيب التنفيذ المقترح

1. اللغة والإعدادات
2. التنقل المعتمد على الحالة
3. الكويز (الداتا + الحالة)
4. الملخصات الذكية
5. نسيان كلمة المرور
6. تنظيف الموديلات من دوال التنقل
7. ربط الإجابات بالحالة

---

## تعريف الإنهاء لكل مهمة

- مفيش منطق أعمال داخل
  UI
- مفيش وصول مباشر إلى
  SharedPreferences
  من الواجهة
- التنقل يتم من خلال
  state
  واضح
- كل خطوة لها مصدر واحد للحالة
