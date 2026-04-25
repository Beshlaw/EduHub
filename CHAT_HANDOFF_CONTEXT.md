# ملف متابعة الشغل

ده الملف اللي تقدر تبعته في أي شات جديد علشان أكمّل من نفس النقطة.

---

## وصلنا لفين

1. تم نقل جزء كبير من اللوجيك من

`UI`

إلى

`Cubit / Service`

في اللغة، تسجيل الدخول، التسجيل، البروفايل، نسيان الباسورد، والكويز.

2. تم تحديث

`Routes`

علشان يعمل

`BlocProvider / MultiBlocProvider`

للشاشات المطلوبة.

3. الكود القديم اتساب كتعليقات بعلامة:

`// OLD UI LOGIC (commented as requested)`

4. في شاشة الكويز:

`lib\features\quizzes\view\pages\quizzes_questions_screen.dart`

اتضاف شرط التايمر عشان التحكم في أزرار التنقل.

---

## آخر نقطة كنا واقفين عندها

تم تنفيذ

refactor

لجزئين في شاشة الكويز:

1. جزء

Question Navigation

اتنقل لملف:

`lib\features\quizzes\view\widgets\quiz_navigation_panel.dart`

2. جزء أزرار التنقل

Previous / Next / Submit

اتنقل لملف:

`lib\features\quizzes\view\widgets\quiz_navigation_buttons.dart`

والشاشة الأساسية بقت أنضف وبتستهلك الويجتس دي من:

`lib\features\quizzes\view\pages\quizzes_questions_screen.dart`

---

## الأسلوب اللي ماشيين بيه

1. أي

English

قبل/بعد العربي يبقى في سطر منفصل.

2. الشرح يكون بالمصري وبشكل مباشر ومختصر.

3. لما نعدّل لوجيك قديم في

UI

نسيبه كـ comment لو مطلوب.

4. نفضّل فصل الويجتس الكبيرة لملفات أصغر جوه نفس

feature/view/widgets

علشان التنظيم.

5. أي تنقل أو قرار business يفضّل يكون من خلال

state

مش من الواجهة مباشرة.

---

## رسالة جاهزة تبعتها في بداية أي شات جديد

كمّل من

`CHAT_HANDOFF_CONTEXT.md`

وخلّي نفس الأسلوب:

- عربي مصري مختصر
- أي

English

في سطر منفصل
- استخراج

`Quiz Navigation`

و

`Quiz Navigation Buttons`

متنفذ بالفعل.
- لو هنكمل بعد كده:

نراجع أي أجزاء متبقية كبيرة في

`quizzes_questions_screen.dart`

ونفصلها لنفس أسلوب

widgets small reusable.
