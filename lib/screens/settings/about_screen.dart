import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('عن ليدر'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // شعار التطبيق
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Icon(Icons.delivery_dining, size: 70, color: Colors.white),
            ),
            const SizedBox(height: 25),
            const Text(
              'تطبيق ليدر - Leader App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'الإصدار 1.0.0',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            
            // محتوى "عن التطبيق"
            _buildInfoCard(
              'من نحن؟',
              'ليدر هو منصتك الرائدة التي تعيد تعريف مفهوم التوصيل والخدمات اللوجستية. نسعى لتسهيل حياتك اليومية من خلال الربط المباشر بين أفضل المطاعم والمتاجر وبين عملائنا الكرام بأسلوب ذكي وسريع.',
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              'رؤيتنا',
              'أن نكون الخيار الأول في عالم التوصيل بالمملكة، من خلال تقديم تجربة مستخدم استثنائية تعتمد على السرعة، الموثوقية، ودعم الكوادر المحلية من مناديب وأصحاب مشاريع.',
            ),
            const SizedBox(height: 30),
            
            const Text('تابعنا على منصات التواصل', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(Icons.language, Colors.blue),
                _buildSocialIcon(Icons.camera_alt_outlined, Colors.purple),
                _buildSocialIcon(Icons.alternate_email, Colors.blueAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 10),
            Text(content, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87), textAlign: TextAlign.justify),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Icon(icon, color: color, size: 30),
    );
  }
}