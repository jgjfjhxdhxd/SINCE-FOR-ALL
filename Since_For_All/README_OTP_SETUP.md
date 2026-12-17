# إعداد تأكيد البريد برمز OTP

## ما تم تعديله في واجهة الطالب
- بعد إنشاء الحساب تظهر خانة رمز OTP في نفس صفحة التسجيل.
- التحقق يتم عبر `db.auth.verifyOtp({ email, token, type: 'signup' })`.
- عند نجاح التحقق يتم تحديث جلسة Supabase ثم التحويل إلى `student/my-courses.html`.
- يوجد زر لإعادة إرسال الرمز باستخدام `db.auth.resend({ type: 'signup', email })`.

## إعداد Supabase المطلوب مرة واحدة
1. افتح مشروع Supabase ثم Authentication → Email Templates → Confirm signup.
2. افتح الملف `supabase/email-templates/confirm-signup.html` وانسخ محتواه إلى قالب الرسالة.
3. القالب يستخدم `{{ .Token }}` لعرض رمز OTP. لا تستبدله بـ `{{ .ConfirmationURL }}` إذا كنت تريد إدخال الرمز يدويًا داخل المنصة.
4. من Authentication → URL Configuration أضف رابط موقع الطالب إلى Redirect URLs. لا يحتاج مسار OTP نفسه إلى رابط تأكيد خارجي، لكن اترك Site URL مضبوطًا على الدومين المنشور.

## صورة المعلم في البريد
- الصورة الجاهزة موجودة باسم `supabase/email-templates/teacher-otp.webp`.
- القالب يشير إلى الرابط العام المتوقع:
  `https://rdratiuwajcuyubeyrwj.supabase.co/storage/v1/object/public/course-media/email/teacher-otp.webp`
- ارفع الصورة إلى bucket `course-media` داخل مجلد `email` باسم `teacher-otp.webp` واجعل bucket/المسار عامًا للقراءة. لم يتم رفع الصورة تلقائيًا من هذه الجلسة لأن واجهة Supabase المتاحة هنا لا توفر عملية رفع ملفات Storage.

## ملاحظة اختبار
فحص JavaScript syntax يتم باستخدام `node --check`. يلزم اختبار إرسال OTP فعليًا من الموقع بعد حفظ قالب Supabase، لأن نجاح وصول الرسالة يعتمد أيضًا على إعداد SMTP وحدود الإرسال في مشروع Supabase.
