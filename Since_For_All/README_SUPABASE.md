# Supabase notes

The portal connects to the existing project `rdratiuwajcuyubeyrwj` with a publishable key only.

Database migrations applied:
- Hide demo seed courses outside preparatory grade 3 by setting them to draft.
- Limit course purchase to the authenticated student's exact stage, grade, and track.
- Protect profile role/academic placement from client-side edits (students can update their display name only).
- Record wallet test purchases as `wallet_test`, not as Fawry transactions.
- Add a pending Fawry request flow and teacher-only manual confirmation RPC.
- Add a unique student/course enrollment index.
- Create public `course-media` and private `lesson-videos` storage buckets with teacher/student policies.

New students get a zero-balance wallet from the existing Auth trigger. The 50,000 EGP test balance is assigned only by the admin-only SQL setup block to the exact demo account email.

## تأكيد البريد الإلكتروني وتدفق التسجيل

- صفحة العودة بعد تأكيد البريد هي `student/auth-callback.html`.
- في Supabase Dashboard افتح **Authentication → URL Configuration → Redirect URLs** وأضف رابط صفحة العودة على الاستضافة، مثل:
  `https://YOUR-DOMAIN/student/auth-callback.html`
- إذا كانت صفحات الطالب منشورة في جذر الموقع بدل مجلد `student`، استخدم المسار الفعلي المقابل.
- يجب أن يكون رابط الموقع الأساسي مضبوطًا في **Site URL** أيضًا.
- عند تفعيل تأكيد البريد، يظل الطالب في صفحة التسجيل برسالة توضح ضرورة تأكيد البريد؛ وبعد الضغط على الرابط يعود إلى صفحة الاستكمال ثم ينتقل إلى `my-courses.html`.
- عند تعطيل تأكيد البريد، ينتقل مباشرة إلى `my-courses.html` بعد نجاح إنشاء الحساب.

## سياسة أسعار الكورسات

| الصف | المسار العام | مسار اللغات |
|---|---:|---:|
| الرابع الابتدائي | مجاني | مجاني |
| الخامس الابتدائي | مجاني | مجاني |
| السادس الابتدائي | 110 جنيه | 125 جنيه |
| الأول الإعدادي | مجاني | مجاني |
| الثاني الإعدادي | 140 جنيه | 160 جنيه |
| الثالث الإعدادي | 170 جنيه | 195 جنيه |

أسعار كورسات التأسيس أقل من الكورسات الأساسية: الرابع والخامس الابتدائي والأول الإعدادي مجانية، والسادس الابتدائي 55/62.5 جنيه، والثاني الإعدادي 70/80 جنيه، والثالث الإعدادي 85/97.5 جنيه (عام/لغات). الدرس الأول من كل كورس تأسيسي مُعدّ كمعاينة مجانية.

## الحساب التجريبي

تم التحقق من وجود حساب الطالب `nenon5170@gmail.com` في Auth، والبريد مؤكد، والملف مضبوط على الصف الثالث الإعدادي / لغات، ورصيده التجريبي 50,000 جنيه. كلمة المرور لم يتم تغييرها. لا تعِد تشغيل كتلة إعداد الحساب بعد بدء اختبار الشراء إلا إذا كنت تقصد إعادة تمويل محفظة فارغة.

هذه الحزمة تشمل واجهة الطالب فقط؛ لا توجد صفحات أو ملفات لوحة مدرس داخلها. وظائف تأكيد الدفع اليدوي تظل في قاعدة البيانات كبنية خلفية فقط، وليست واجهة مدرس.

## Full-year Grade 3 Preparatory courses
Run `supabase/migrations/20261217_full_year_grade3_courses.sql` in Supabase SQL Editor. It adds `original_price` and `is_full_year`, then publishes two Grade 3 Preparatory courses:
- General: 650 EGP before discount, 410 EGP sale price.
- Languages: `Full-Year Course - Grade 9 (Languages)`, 860 EGP before discount, 530 EGP sale price.
The two courses use separate thumbnail assets and are filtered to their matching student track. They do not appear in the homepage course grid.

For the demo student, follow `DEMO_ACCOUNT_SETUP.md` after creating the Auth user in the Supabase Dashboard.
