# Since For All — Student Portal

هذه الحزمة تخص واجهة الطالب فقط. لوحة المدرس ليست ضمن هذه النسخة ولم يبدأ تنفيذها.

## صفحات الطالب
- الرئيسية والكورسات والتفاصيل
- إنشاء الحساب وتسجيل الدخول
- كورساتي ومشغل الدروس وحسابي والشراء

## تسجيل الحساب والدخول
- إذا كان تأكيد البريد معطلاً في Supabase، يتم إنشاء الحساب وتسجيل الدخول تلقائيًا ثم الانتقال إلى «كورساتي».
- إذا كان تأكيد البريد مفعلاً، يجب تأكيد البريد أولًا؛ لا يمكن للواجهة تجاوز إعداد أمان Supabase. بعد التأكيد يمكن فتح رابط العودة للمنصة وسيتم التقاط الجلسة إذا كان رابط إعادة التوجيه مضبوطًا في Supabase.
- عند وجود جلسة صالحة، تختفي روابط إنشاء الحساب وتسجيل الدخول ويظهر زر تسجيل الخروج.
- بعد تسجيل الخروج تعود روابط الدخول وإنشاء الحساب.

## النشر
ارفع مجلد `student` إلى استضافة صفحات ثابتة مع الحفاظ على المجلدات الفرعية، واجعل `student/index.html` صفحة البداية. اضبط Site URL وRedirect URLs في إعدادات Supabase Auth على رابط الاستضافة الفعلي.

## Supabase
راجع `README_SUPABASE.md` و`SUPABASE_SETUP.sql` قبل التشغيل. لا تضع service-role key داخل ملفات الواجهة.

## Latest update — 17 Dec 2026
- Student signup OTP and password login both route to `my-courses.html`.
- Supabase Auth session persistence is explicitly enabled with localStorage and automatic token refresh.
- The My Courses page shows enrolled courses and additional courses available to the signed-in student's grade/track.
- Full-year Grade 3 Preparatory courses are published only to the matching student track and are excluded from the homepage course grid.
- Run `supabase/migrations/20261217_full_year_grade3_courses.sql` in Supabase SQL Editor to add/update the two full-year courses.
- See `DEMO_ACCOUNT_SETUP.md` for the demo student account setup.
