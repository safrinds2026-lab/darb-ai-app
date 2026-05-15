# 🎓 Darib AI - دَرْب | منصة تعليمية ذكية

<div align="center">
  <img width="1200" height="475" alt="Darib AI Banner" src="https://github.com/user-attachments/assets/0aa67016-6eaf-458a-adb2-6e31a0763ed6" />
</div>

## 📖 نبذة عن المشروع

**دَرْب** هي منصة تعليمية ذكية مبتكرة مصممة خصيصاً لطلبة الثانوية العامة في الأردن. تستخدم تقنيات الذكاء الاصطناعي (Google Gemini) لتحويل المادة الدراسية إلى محتوى تفاعلي ذكي يناسب احتياجات الطلاب والمعلمين.

### ✨ الرؤية الاستراتيجية
ردم الفجوة الرقمية في التعليم الأردني من خلال توفير أدوات ذكية تُمكّن الطالب وتدعم المعلم.

---

## 🎯 الميزات الرئيسية

### 👨‍🎓 **ركن الطالب**
- 🔬 **تحليل كامل** - تحليل شامل وعميق للمادة الدراسية
- ⚡ **ملخص ذكي** - تلخيص سريع للمحتوى الأساسي
- 🧠 **خريطة ذهنية** - تنظيم المفاهيم بطريقة بصرية وسهلة التذكر
- 📊 **عرض تقديمي** - تحويل المادة إلى شرائح احترافية

### 👨‍🏫 **ركن المعلم**
- 📋 **خطة الدرس** - إعداد خطط درس احترافية وشاملة
- ✍️ **ورقة عمل** - إنشاء أوراق عمل ذكية وتفاعلية
- 🎨 **تخطيط بصري** - تصميم إنفوجرافيكس تعليمية
- 🎬 **سكريبت فيديو** - كتابة سكريبت تعليمي احترافي

---

## 🛠 المتطلبات والتقنيات

### المتطلبات الأساسية
- **Node.js** (v18 أو أحدث)
- **npm** أو **yarn**
- **مفتاح Google Gemini API**

### المكتبات والأدوات المستخدمة
```json
{
  "React": "19.2.4",
  "TypeScript": "5.8.2",
  "Vite": "6.2.0",
  "Tailwind CSS": "للتصميم",
  "Google Generative AI": "1.38.0"
}
```

---

## 📦 التثبيت والتشغيل

### 1️⃣ استنساخ المستودع
```bash
git clone https://github.com/safrinds2026-lab/darb-ai-app.git
cd darb-ai-app
```

### 2️⃣ تثبيت المتعلقات
```bash
npm install
```

### 3️⃣ إعداد مفتاح API
أنشئ ملف `.env.local` في جذر المشروع وأضف مفتاح Gemini API:
```env
VITE_GEMINI_API_KEY=your_gemini_api_key_here
```

**للحصول على مفتاح API:**
1. اذهب إلى [Google AI Studio](https://aistudio.google.com/app/apikey)
2. اضغط على "Create API Key"
3. انسخ المفتاح وضعه في `.env.local`

### 4️⃣ تشغيل التطبيق محلياً
```bash
npm run dev
```
التطبيق سيكون متاحاً على: `http://localhost:3000`

### 5️⃣ البناء للإنتاج
```bash
npm run build
```

### 6️⃣ عرض المعاينة
```bash
npm run preview
```

---

## 📁 هيكل المشروع

```
darb-ai-app/
├── App.tsx                 # المكون الرئيسي للتطبيق
├── index.tsx              # نقطة الدخول
├── types.ts               # تعريفات TypeScript
├── index.html             # الصفحة الأساسية
├── metadata.json          # بيانات التطبيق
├── services/
│   └── geminiService.ts   # خدمة Gemini AI
├── package.json           # المتعلقات والإعدادات
├── tsconfig.json          # إعدادات TypeScript
├── vite.config.ts         # إعدادات Vite
└── .env.local             # متغيرات البيئة (لا تُرفع على Git)
```

---

## 🚀 كيفية الاستخدام

### للطالب:
1. اختر "ركن الطالب" من اللسان العلوي
2. ارفع صورة المادة أو أضف نص
3. اختر نمط التحليل المطلوب (تحليل، ملخص، خريطة ذهنية، عرض)
4. اضغط "توليد المحتوى الآن"
5. انتظر التحليل الذكي
6. يمكنك نسخ المحتوى أو مشاركته

### للمعلم:
1. اختر "ركن المعلم"
2. اتبع نفس الخطوات السابقة
3. اختر من: خطة الدرس، ورقة عمل، تخطيط بصري، أو سكريبت فيديو

---

## 🔐 أمان البيانات

- ✅ مفتاح API لا يُخزّن في الكود
- ✅ استخدام متغيرات البيئة `.env.local`
- ✅ لا يتم حفظ البيانات على الخادم
- ✅ الاتصال آمن (HTTPS)

---

## 🐛 استكشاف الأخطاء

### المشكلة: "GEMINI_API_KEY غير معرّف"
**الحل:**
- تأكد من إنشاء ملف `.env.local`
- تأكد من نسخ مفتاح API بشكل صحيح
- أعد تشغيل خادم التطوير: `npm run dev`

### المشكلة: "خطأ في الاتصال بـ Gemini"
**الحل:**
- تحقق من صحة مفتاح API
- تأكد من الاتصال بالإنترنت
- تحقق من حد المعدل (Rate Limit) للـ API

### المشكلة: الصورة كبيرة جداً
**الحل:**
- الحد الأقصى لحجم الصورة: 5MB
- يرجى ضغط الصورة أو اختيار صورة أصغر

---

## 📚 التوثيق الإضافية

### الأنواع (Types)
```typescript
enum AnalysisMode {
  GENERAL,          // تحليل كامل
  SUMMARY,          // ملخص ذكي
  MIND_MAP,         // خريطة ذهنية
  PRESENTATION,     // عرض تقديمي
  TEACHER_PLAN,     // خطة الدرس
  WORKSHEET,        // ورقة عمل
  INFOGRAPHIC,      // تخطيط بصري
  VIDEO            // سكريبت فيديو
}
```

### الواجهات (Interfaces)
```typescript
interface AnalysisResult {
  lessonTitle: string;
  explanation: string;
  ministerialTip: string;
  mindMap?: string;
  summary?: string;
  teacherPlan?: string;
  worksheet?: string;
  infographicData?: string;
  videoScenario?: string;
  presentation?: Slide[];
}
```

---

## 🤝 المساهمة

نرحب بمساهماتك! لإرسال تحسينات:

1. Fork المستودع
2. أنشئ فرع جديد: `git checkout -b feature/your-feature`
3. اعمل على التحسينات
4. اعمل Commit: `git commit -am 'Add new feature'`
5. اعمل Push: `git push origin feature/your-feature`
6. افتح Pull Request

---

## 📄 الترخيص

جميع الحقوق محفوظة لمنصة دَرْب @ 2026
بإشراف **مدرسة منشية حسبان الثانوية** - **وزارة التربية والتعليم الأردنية**

---

## 📞 التواصل والدعم

- 🐛 للإبلاغ عن أخطاء: افتح [Issue](https://github.com/safrinds2026-lab/darb-ai-app/issues)
- 💡 للاقتراحات: شارك ملاحظاتك عبر [Discussions](https://github.com/safrinds2026-lab/darb-ai-app/discussions)
- 📧 البريد الإلكتروني: `info@darib.edu.jo` (مثال)

---

## 🌟 الشكر والتقدير

شكر خاص لـ:
- 🙏 معلمي مدرسة منشية حسبان الثانوية
- 🎓 طلبة الثانوية العامة في الأردن
- 🤖 Google Gemini AI على التقنية المتقدمة
- 💻 مجتمع Open Source العربي

---

## 📊 الإحصائيات

- ⭐ النجوم: يتابع
- 👁️ المراقبون: يتابع
- 🍴 الـ Forks: يتابع
- 📝 الـ Issues: يتابع
- 💬 Discussions: مرحباً بك

---

<div align="center">
  
**"نحو بيئة تعليمية أردنية ذكية، تُمكّن الطالب وتدعم المعلم."**

**[زيارة الموقع](https://ai.studio/apps/drive/1tmWbKtyaM1otdFxDwcYxplknnfUxWLop)** | **[المستودع](https://github.com/safrinds2026-lab/darb-ai-app)** | **[الإبلاغ عن خطأ](https://github.com/safrinds2026-lab/darb-ai-app/issues)**

<sub>تم التطوير بـ ❤️ من قبل فريق دَرْب التعليمي</sub>

</div>
