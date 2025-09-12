import 'package:flutter/material.dart';
import 'package:newcairo/util/color_resources.dart';

/// شاشة سياسة الخصوصية لتطبيق "نيوكايرو"
/// طريقة الاستخدام: Navigator.push(context, MaterialPageRoute(builder: (_) => PrivacyPolicyScreen()));

class PrivacyPolicyScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('سياسة الخصوصية'),
          centerTitle: true,
          backgroundColor: Theme.of(context).primaryColor,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // عنوان فرعي
                Text(
                  'سياسة الإستخدام و خصوصية نيوكايرو أبليكيشن',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                // المحتوى: استخدم SelectableText لتمكين النسخ
                _sectionTitle('مقدمة'),
                const SelectableText(
                  'في نيوكايرو، نحن ملتزمون بحماية خصوصيتك وضمان أمن معلوماتك الشخصية. توضح سياسة الخصوصية هذه كيفية جمع واستخدام وحماية المعلومات التي تقدمها عند استخدام تطبيق الهاتف المحمول الخاص بنا ("نيوكايرو"). باستخدام التطبيق، فإنك توافق على جمع واستخدام المعلومات الخاصة بك وفقا لسياسة الخصوصية هذه.',
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 12),

                _sectionTitle('المعلومات التي نجمعها'),
                const SelectableText('\u2022 المعلومات الشخصية: عندما تقوم بالتسجيل للحصول على حساب على نيوكايرو، قد نقوم بجمع معلومات شخصية مثل اسمك وعنوان بريدك الإلكتروني ورقم الهاتف والموقع.'),
                const SizedBox(height: 6),
                const SelectableText('\u2022 معلومات الاستخدام: قد نقوم بجمع معلومات حول تفاعلاتك مع التطبيق، بما في ذلك الصفحات التي تزورها، والميزات التي تستخدمها، والمحتوى الذي تصل إليه.'),
                const SizedBox(height: 6),
                const SelectableText('\u2022 معلومات الجهاز: قد نقوم بجمع معلومات حول الجهاز الذي تستخدمه للوصول إلى التطبيق، بما في ذلك نوع جهازك ونظام التشغيل ومعرفات الجهاز الفريدة.'),
                const SizedBox(height: 12),

                _sectionTitle('كيف نستخدم معلوماتك'),
                const SelectableText('\u2022 توفير الخدمات وتحسينها: نستخدم المعلومات التي تم جمعها لتوفير خدماتنا وتحسينها، وتخصيص تجربتك، وتحليل أنماط الاستخدام لتحسين وظائف التطبيق.'),
                const SizedBox(height: 6),
                const SelectableText('\u2022 التواصل: قد نستخدم معلومات الاتصال الخاصة بك للتواصل معك بشأن حسابك والرد على الاستفسارات وإرسال التحديثات والإشعارات المهمة.'),
                const SizedBox(height: 6),
                const SelectableText('\u2022 التسويق: بموافقتك، قد نرسل لك مواد ترويجية وعروض خاصة تتعلق بـ نيوكايرو وشركائنا.'),
                const SizedBox(height: 12),

                _sectionTitle('مشاركة المعلومات'),
                const SelectableText('\u2022 مقدمو خدمات الطرف الثالث: قد نشارك معلوماتك مع مقدمي خدمات الطرف الثالث الذين يساعدوننا في تشغيل التطبيق، وإجراء الأنشطة التجارية، وتقديم الخدمات لك.'),
                const SizedBox(height: 6),
                const SelectableText('\u2022 الامتثال القانوني: قد نكشف عن معلوماتك عندما يقتضي القانون ذلك أو استجابة لطلبات قانونية، مثل أوامر المحكمة أو مذكرات الاستدعاء، أو لحماية حقوقنا أو ممتلكاتنا أو سلامتنا.'),
                const SizedBox(height: 12),

                _sectionTitle('أمن البيانات'),
                const SelectableText('\u2022 نقوم بتنفيذ التدابير الفنية والتنظيمية المناسبة لحماية معلوماتك من الوصول غير المصرح به أو التغيير أو الكشف أو التدمير.'),
                const SizedBox(height: 6),
                const SelectableText('\u2022 على الرغم من الجهود التي نبذلها، لا توجد إجراءات أمنية غير قابلة للاختراق، ولا يمكننا ضمان أمان معلوماتك المنقولة عبر الإنترنت.'),
                const SizedBox(height: 12),

                _sectionTitle('الاحتفاظ بالبيانات'),
                const SelectableText('\u2022 نحن نحتفظ بمعلوماتك الشخصية طالما كان ذلك ضروريًا لتحقيق الأغراض الموضحة في سياسة الخصوصية هذه، ما لم تكن هناك فترة احتفاظ أطول مطلوبة أو مسموح بها بموجب القانون.'),
                const SizedBox(height: 12),

                _sectionTitle('خصوصية الأطفال'),
                const SelectableText('التطبيق غير مخصص للأطفال الذين تقل أعمارهم عن 13 عامًا، ولا نجمع معلومات شخصية من الأطفال دون هذا العمر عمدًا. إذا كنت تعتقد أننا قمنا بجمع معلومات عن غير قصد من طفل أقل من 13 عامًا، فيرجى الاتصال بنا على الفور.'),
                const SizedBox(height: 12),

                _sectionTitle('تغييرات في سياسة الخصوصية'),
                const SelectableText('نحتفظ بالحق في تحديث أو تعديل سياسة الخصوصية هذه في أي وقت. ستكون أي تغييرات سارية فور نشر سياسة الخصوصية المنقحة على التطبيق. إن استمرارك في استخدام التطبيق بعد نشر التغييرات يشكل قبولًا لهذه التغييرات.'),
                const SizedBox(height: 20),

                // توقيع شكر
                Center(
                  child: Text(
                    'شكرًا لك على ثقتك في نيوكايرو بمعلوماتك الشخصية.',
                    style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 30),


              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        textAlign: TextAlign.right,
      ),
    );
  }
}
