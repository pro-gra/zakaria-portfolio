import 'dart:math' as math;
import 'package:flutter/material.dart';

const bg = Color(0xFF050706), lime = Color(0xFFB9FF62), muted = Color(0xFF9AA39C);
void main() => runApp(const NovaryxApp());

class NovaryxApp extends StatelessWidget {
  const NovaryxApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'Zakaria Fahsi — NOVARYX', debugShowCheckedModeBanner: false,
    theme: ThemeData.dark(useMaterial3: true).copyWith(scaffoldBackgroundColor: bg, colorScheme: const ColorScheme.dark(primary: lime, surface: bg)),
    home: const ExperiencePage(),
  );
}

class ExperiencePage extends StatefulWidget {
  const ExperiencePage({super.key});
  @override State<ExperiencePage> createState() => _ExperiencePageState();
}
class _ExperiencePageState extends State<ExperiencePage> with TickerProviderStateMixin {
  final scroll = ScrollController();
  final home = GlobalKey(), work = GlobalKey(), story = GlobalKey(), contact = GlobalKey();
  late final motion = AnimationController(vsync: this, duration: const Duration(seconds: 28))..repeat();
  late final float = AnimationController(vsync: this, duration: const Duration(seconds: 5))..repeat(reverse: true);
  bool menu = false;
  @override void dispose() { motion.dispose(); float.dispose(); scroll.dispose(); super.dispose(); }
  void jump(GlobalKey key) { setState(() => menu = false); final c = key.currentContext; if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 950), curve: Curves.easeInOutCubic); }

  @override Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
    final wide = box.maxWidth > 850;
    return Scaffold(body: Stack(children: [
      Positioned.fill(child: AnimatedBuilder(animation: motion, builder: (_, __) => CustomPaint(painter: Atmosphere(motion.value)))),
      Positioned.fill(child: IgnorePointer(child: DecoratedBox(decoration: BoxDecoration(gradient: RadialGradient(center: const Alignment(.5, -.4), radius: 1.2, colors: [const Color(0xFF1B2B1D).withOpacity(.4), Colors.transparent, bg], stops: const [0, .52, 1]))))),
      CustomScrollView(controller: scroll, slivers: [
        SliverToBoxAdapter(child: nav(wide)),
        SliverToBoxAdapter(child: hero(wide, box.maxWidth)),
        SliverToBoxAdapter(child: marquee()),
        SliverToBoxAdapter(child: projects(wide)),
        SliverToBoxAdapter(child: journey(wide)),
        SliverToBoxAdapter(child: contactSection(wide)),
        SliverToBoxAdapter(child: footer()),
      ]),
      if (menu && !wide) Positioned(top: 76, left: 16, right: 16, child: menuCard()),
    ]));
  });

  Widget nav(bool wide) => Padding(padding: EdgeInsets.fromLTRB(wide ? 100 : 20, 22, wide ? 100 : 20, 12), child: Row(children: [
    const Text('N/', style: TextStyle(color: lime, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -3)),
    const SizedBox(width: 10), const Text('NOVARYX', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 3)),
    const Spacer(),
    if (wide) ...[
      navLink('INDEX', home), navLink('SELECTED WORK', work), navLink('THE JOURNEY', story), navLink('CONTACT', contact),
      const SizedBox(width: 18),
      Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9), decoration: BoxDecoration(border: Border.all(color: lime.withOpacity(.35)), borderRadius: BorderRadius.circular(30)), child: const Row(children: [Icon(Icons.circle, size: 6, color: lime), SizedBox(width: 8), Text('BUILDING IN PUBLIC', style: TextStyle(color: lime, fontSize: 8, letterSpacing: 1.2))])),
    ] else IconButton(onPressed: () => setState(() => menu = !menu), icon: Icon(menu ? Icons.close : Icons.menu, color: Colors.white)),
  ]));
  Widget navLink(String label, GlobalKey key) => TextButton(onPressed: () => jump(key), child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(label, style: const TextStyle(color: Color(0xFFB7C0B9), fontSize: 9, letterSpacing: 1.2))));
  Widget menuCard() => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF111812), border: Border.all(color: lime.withOpacity(.25)), borderRadius: BorderRadius.circular(16)), child: Column(children: [menuLink('INDEX', home), menuLink('SELECTED WORK', work), menuLink('THE JOURNEY', story), menuLink('CONTACT', contact)]));
  Widget menuLink(String s, GlobalKey k) => TextButton(onPressed: () => jump(k), child: Align(alignment: Alignment.centerLeft, child: Text(s, style: const TextStyle(color: Colors.white, letterSpacing: 2))));

  Widget hero(bool wide, double width) => Container(key: home, constraints: BoxConstraints(minHeight: wide ? 690 : 0), padding: EdgeInsets.fromLTRB(wide ? 100 : 22, wide ? 75 : 30, wide ? 80 : 22, 80), child: wide
    ? Row(children: [Expanded(flex: 11, child: heroCopy(true)), Expanded(flex: 9, child: SizedBox(height: 560, child: portrait(true)))])
    : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [SizedBox(height: math.min(width * .98, 410), child: portrait(false)), const SizedBox(height: 8), heroCopy(false)]));
  Widget heroCopy(bool wide) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    eyebrow('INDEPENDENT MIND  /  BUILDER OF WHAT’S NEXT'),
    const SizedBox(height: 30),
    Text('IDEAS INTO', style: TextStyle(fontSize: wide ? 70 : 43, height: .92, letterSpacing: -5, fontWeight: FontWeight.w900)),
    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('REALITY', style: TextStyle(fontSize: wide ? 84 : 55, height: .98, letterSpacing: -6, fontWeight: FontWeight.w900, color: lime)), const Padding(padding: EdgeInsets.only(left: 8, bottom: 9), child: Icon(Icons.north_east, color: lime, size: 28))]),
    const SizedBox(height: 24),
    const SizedBox(width: 500, child: Text('I’m Zakaria Fahsi — a computer science student, developer and product builder. I turn curiosity into code, code into products, and ambitious ideas into things people can use.', style: TextStyle(color: muted, fontSize: 15, height: 1.9))),
    const SizedBox(height: 28),
    Wrap(spacing: 12, runSpacing: 12, children: [action('EXPLORE THE WORK', () => jump(work), true), action('MY JOURNEY ↓', () => jump(story), false)]),
    const SizedBox(height: 44),
    const Wrap(spacing: 28, runSpacing: 14, children: [_Stat('10', 'STARTED CODING'), _Stat('03+', 'PRODUCTS IN MOTION'), _Stat('CN', 'COMPUTER SCIENCE')]),
  ]);

  Widget portrait(bool wide) => AnimatedBuilder(animation: Listenable.merge([motion, float]), builder: (_, __) {
    final t = motion.value * math.pi * 2, bob = math.sin(float.value * math.pi) * 10;
    return Stack(clipBehavior: Clip.none, alignment: Alignment.center, children: [
      Container(width: wide ? 450 : 300, height: wide ? 450 : 300, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [lime.withOpacity(.18), const Color(0xFF17251A).withOpacity(.12), Colors.transparent]), boxShadow: [BoxShadow(color: lime.withOpacity(.12), blurRadius: 100, spreadRadius: 24)])),
      Transform.rotate(angle: t * .13, child: Container(width: wide ? 485 : 330, height: wide ? 185 : 125, decoration: BoxDecoration(border: Border.all(color: lime.withOpacity(.55)), borderRadius: BorderRadius.circular(999)))),
      Transform.rotate(angle: -t * .1, child: Container(width: wide ? 390 : 275, height: wide ? 500 : 345, decoration: BoxDecoration(border: Border.all(color: Colors.white.withOpacity(.13)), borderRadius: BorderRadius.circular(999)))),
      Transform.translate(offset: Offset(0, bob), child: Transform.scale(scale: 1 + math.sin(t) * .012, child: Image.asset('assets/images/portfolioimage.png', width: wide ? 475 : 340, height: wide ? 510 : 360, fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.person, color: lime, size: 160)))),
      Positioned(top: wide ? 48 : 10, right: 0, child: floatTag('01 / HUMAN × MACHINE')),
      Positioned(bottom: wide ? 48 : 8, left: 0, child: floatTag('CURIOUS BY DESIGN')),
      Positioned(right: wide ? 28 : 8, bottom: wide ? 125 : 65, child: Container(width: 9, height: 9, decoration: const BoxDecoration(color: lime, shape: BoxShape.circle, boxShadow: [BoxShadow(color: lime, blurRadius: 18, spreadRadius: 5)])),
    ]);
  });
  Widget floatTag(String s) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9), decoration: BoxDecoration(color: const Color(0xDD0C120D), border: Border.all(color: lime.withOpacity(.3)), borderRadius: BorderRadius.circular(4)), child: Text(s, style: const TextStyle(color: lime, fontSize: 8, letterSpacing: 1.2, fontWeight: FontWeight.bold)));
  Widget eyebrow(String s) => Row(children: [Container(width: 24, height: 1, color: lime), const SizedBox(width: 11), Flexible(child: Text(s, style: const TextStyle(color: lime, fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.w800)))]);
  Widget action(String s, VoidCallback f, bool fill) => ElevatedButton(onPressed: f, style: ElevatedButton.styleFrom(backgroundColor: fill ? lime : Colors.transparent, foregroundColor: fill ? bg : Colors.white, elevation: 0, side: fill ? BorderSide.none : BorderSide(color: Colors.white.withOpacity(.3)), padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 19), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3))), child: Text(s, style: const TextStyle(fontSize: 9, letterSpacing: 1.2, fontWeight: FontWeight.w900)));

  Widget marquee() => Container(margin: const EdgeInsets.symmetric(vertical: 10), padding: const EdgeInsets.symmetric(vertical: 20), decoration: BoxDecoration(border: Border.symmetric(horizontal: BorderSide(color: Colors.white.withOpacity(.09)))), child: const Center(child: Text('SOFTWARE  ✳  ARTIFICIAL INTELLIGENCE  ✳  PRODUCT ENGINEERING  ✳  ROBOTICS  ✳', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF758078), fontSize: 9, letterSpacing: 2))));

  Widget projects(bool wide) => Container(key: work, padding: EdgeInsets.fromLTRB(wide ? 100 : 22, 105, wide ? 100 : 22, 105), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    eyebrow('01  /  SELECTED EXPERIMENTS & PRODUCTS'), const SizedBox(height: 22),
    Text('BUILT TO\\nMOVE THINGS FORWARD.', style: TextStyle(fontSize: wide ? 58 : 37, height: 1, letterSpacing: -3, fontWeight: FontWeight.w900)),
    const SizedBox(height: 18), const Text('Real-world ideas I’ve taken from concept toward product.', style: TextStyle(color: muted, fontSize: 13)), const SizedBox(height: 42),
    LayoutBuilder(builder: (_, c) { final cols = c.maxWidth > 900 ? 3 : c.maxWidth > 560 ? 2 : 1; return GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: cols, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: cols == 1 ? 1.12 : .76, children: const [
      _Project('01', 'BRIKOOL', 'SERVICE MARKETPLACE', 'Making home services easier to discover, request and manage.', 'FLUTTER / FIREBASE', 'B', Color(0xFF294B31)),
      _Project('02', 'FYCO', 'FASHION COMMERCE', 'A focused digital shopping experience built around product and brand.', 'ECOMMERCE / ANALYTICS', 'F', Color(0xFF53372E)),
      _Project('03', 'LOCATION\\nANDALOUS', 'MOBILITY PLATFORM', 'A modern car-rental journey with availability and booking workflows.', 'FLUTTER / FIREBASE', 'A', Color(0xFF303E54)),
    ]); }),
  ]));

  Widget journey(bool wide) => Container(key: story, color: const Color(0xFF0B100C), padding: EdgeInsets.fromLTRB(wide ? 100 : 22, 105, wide ? 100 : 22, 105), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    eyebrow('02  /  THE LONG GAME'), const SizedBox(height: 22),
    Text('A CURIOUS MIND.\\nA BUILDER’S PATH.', style: TextStyle(fontSize: wide ? 58 : 39, height: 1, letterSpacing: -3, fontWeight: FontWeight.w900)),
    const SizedBox(height: 20), const SizedBox(width: 650, child: Text('My journey started at 10 years old with C. Every new discipline expanded the way I think about technology — from data and security to full products, cloud systems and AI.', style: TextStyle(color: muted, fontSize: 14, height: 1.9))),
    const SizedBox(height: 48),
    const _Step('01', 'AGE 10  /  THE FIRST SPARK', 'C programming', 'The beginning: logic, problem-solving and learning how software works from the ground up.'),
    const _Step('02', 'THE DATA YEARS', 'Python & data analysis', 'Exploring data, finding patterns and turning information into insight.'),
    const _Step('03', 'THINKING IN SYSTEMS', 'Cybersecurity', 'An exploration of digital security and how systems can be protected.'),
    const _Step('04', 'FROM CODE TO PRODUCTS', 'Flutter · Dart · Firebase', 'Building cross-platform applications and connecting product experiences to cloud backends.'),
    const _Step('05', 'RIGHT NOW  /  CHONGQING, CHINA', 'Computer Science · AI', 'Studying Computer Science at CQUPT, developing strong AI prompting skills and exploring intelligent systems and robotics.'),
    const SizedBox(height: 22),
    const Wrap(spacing: 8, runSpacing: 8, children: [_Chip('C'), _Chip('PYTHON'), _Chip('DATA ANALYSIS'), _Chip('CYBERSECURITY'), _Chip('FLUTTER'), _Chip('DART'), _Chip('FIREBASE'), _Chip('AI PROMPTING'), _Chip('ROBOTICS')]),
  ]));

  Widget contactSection(bool wide) => Container(key: contact, padding: EdgeInsets.fromLTRB(wide ? 100 : 22, 110, wide ? 100 : 22, 110), child: Stack(children: [
    Positioned(right: 0, top: 0, child: Text('N/', style: TextStyle(fontSize: wide ? 190 : 110, height: .8, color: lime.withOpacity(.055), fontWeight: FontWeight.w900, letterSpacing: -15))),
    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [eyebrow('03  /  NEXT IS BUILT TOGETHER'), const SizedBox(height: 24), Text('LET’S MAKE\\nSOMETHING\\nMATTER.', style: TextStyle(fontSize: wide ? 76 : 48, height: .94, letterSpacing: -4, fontWeight: FontWeight.w900)), const SizedBox(height: 22), const Text('Open to ambitious collaborations, product ideas and conversations about technology.', style: TextStyle(color: muted, fontSize: 14, height: 1.8)), const SizedBox(height: 30), action('START A CONVERSATION ↗', () {}, true), const SizedBox(height: 14), const Text('CONTACT DETAILS TO BE ADDED BEFORE LAUNCH', style: TextStyle(color: Color(0xFF657067), fontSize: 8, letterSpacing: 1.5))]),
  ]));
  Widget footer() => const Padding(padding: EdgeInsets.fromLTRB(22, 24, 22, 30), child: Row(children: [Text('NOVARYX', style: TextStyle(color: lime, fontWeight: FontWeight.w900, letterSpacing: 2)), Spacer(), Text('IDEAS INTO REALITY  ·  2026', style: TextStyle(color: Color(0xFF68736B), fontSize: 8, letterSpacing: 1.4))]));
}

class _Stat extends StatelessWidget { final String n, label; const _Stat(this.n, this.label); @override Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(n, style: const TextStyle(color: lime, fontSize: 25, fontWeight: FontWeight.w900)), const SizedBox(height: 5), Text(label, style: const TextStyle(color: Color(0xFF7D887F), fontSize: 8, letterSpacing: 1.1))]); }

class _Project extends StatefulWidget {
  final String number, name, category, description, stack, glyph; final Color accent;
  const _Project(this.number, this.name, this.category, this.description, this.stack, this.glyph, this.accent);
  @override State<_Project> createState() => _ProjectState();
}
class _ProjectState extends State<_Project> {
  bool hover = false;
  @override Widget build(BuildContext context) => MouseRegion(onEnter: (_) => setState(() => hover = true), onExit: (_) => setState(() => hover = false), child: AnimatedContainer(duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic, transform: Matrix4.identity()..translate(0.0, hover ? -9.0 : 0.0), padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: const Color(0xFF0D130F), border: Border.all(color: hover ? lime.withOpacity(.65) : Colors.white.withOpacity(.09)), borderRadius: BorderRadius.circular(8), boxShadow: hover ? [BoxShadow(color: lime.withOpacity(.1), blurRadius: 35)] : []), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Text(widget.number, style: const TextStyle(color: muted, fontSize: 10)), const Spacer(), Icon(Icons.arrow_outward, color: hover ? lime : muted, size: 17)]), const Spacer(),
    Container(height: 145, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [widget.accent, bg])), child: Stack(children: [Positioned(right: 10, top: -35, child: Text(widget.glyph, style: TextStyle(fontSize: 180, height: 1, fontWeight: FontWeight.w900, color: Colors.white.withOpacity(.08), letterSpacing: -15))), const Positioned(left: 16, bottom: 14, child: Text('NOVARYX / CASE STUDY', style: TextStyle(color: Colors.white70, fontSize: 8, letterSpacing: 1.4)))])),
    const SizedBox(height: 22), Text(widget.category, style: const TextStyle(color: lime, fontSize: 8, letterSpacing: 1.5, fontWeight: FontWeight.bold)), const SizedBox(height: 10), Text(widget.name, style: const TextStyle(color: Colors.white, fontSize: 24, height: 1, letterSpacing: -1, fontWeight: FontWeight.w900)), const SizedBox(height: 12), Text(widget.description, style: const TextStyle(color: muted, fontSize: 11, height: 1.7)), const Spacer(), Text(widget.stack, style: const TextStyle(color: Color(0xFF78847A), fontSize: 8, letterSpacing: 1.2)),
  ])));
}

class _Step extends StatelessWidget {
  final String n, era, title, desc; const _Step(this.n, this.era, this.title, this.desc);
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 29), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    SizedBox(width: 48, child: Text(n, style: const TextStyle(color: lime, fontSize: 12, fontWeight: FontWeight.w900))),
    Expanded(child: Container(padding: const EdgeInsets.only(left: 20, bottom: 5), decoration: const BoxDecoration(border: Border(left: BorderSide(color: Color(0xFF3B4C3D)))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(era, style: const TextStyle(color: Color(0xFF758178), fontSize: 8, letterSpacing: 1.5, fontWeight: FontWeight.bold)), const SizedBox(height: 8), Text(title, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)), const SizedBox(height: 7), Text(desc, style: const TextStyle(color: muted, fontSize: 12, height: 1.75)),
    ]))),
  ]));
}
class _Chip extends StatelessWidget { final String s; const _Chip(this.s); @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), decoration: BoxDecoration(border: Border.all(color: lime.withOpacity(.18)), borderRadius: BorderRadius.circular(3)), child: Text(s, style: const TextStyle(color: Color(0xFFB7C1B8), fontSize: 8, letterSpacing: 1.1))); }

class Atmosphere extends CustomPainter {
  final double t; Atmosphere(this.t);
  @override void paint(Canvas canvas, Size size) {
    final p = Paint()..color = lime.withOpacity(.035)..strokeWidth = .6; const step = 54.0; final drift = t * step;
    for (double x = -step + drift; x < size.width + step; x += step) canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    for (double y = -step + drift; y < size.height + step; y += step) canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    for (int i = 0; i < 65; i++) { final x = ((i * 137.5) % size.width + math.sin(t * math.pi * 2 + i) * 12) % size.width; final y = ((i * 83.7) % size.height + t * 22) % size.height; final dot = Paint()..color = lime.withOpacity(.12 + .15 * (.5 + .5 * math.sin(t * math.pi * 2 + i))); canvas.drawCircle(Offset(x, y), i % 7 == 0 ? 1.5 : .7, dot); }
    final y = (t * size.height) % size.height; final scan = Paint()..shader = LinearGradient(colors: [Colors.transparent, lime.withOpacity(.025), Colors.transparent]).createShader(Rect.fromLTWH(0, y, size.width, 90)); canvas.drawRect(Rect.fromLTWH(0, y, size.width, 90), scan);
  }
  @override bool shouldRepaint(covariant Atmosphere old) => old.t != t;
}