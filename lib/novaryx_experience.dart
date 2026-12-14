import 'dart:math' as math;
import 'package:flutter/material.dart';

const bg = Color(0xFF070909);
const lime = Color(0xFFB9FF62);
const muted = Color(0xFF9AA39C);

class NovaryxApp extends StatelessWidget {
  const NovaryxApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Zakaria Fahsi — NOVARYX',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: lime, surface: bg),
    ),
    home: const PortfolioPage(),
  );
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});
  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}
class _PortfolioPageState extends State<PortfolioPage> with TickerProviderStateMixin {
  final scroll = ScrollController();
  final home = GlobalKey(), about = GlobalKey(), work = GlobalKey(), gallery = GlobalKey(), contact = GlobalKey();
  late final spin = AnimationController(vsync: this, duration: const Duration(seconds: 24))..repeat();
  late final float = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
  bool menu = false;
  double offset = 0;

  @override
  void initState() {
    super.initState();
    scroll.addListener(() { if (mounted) setState(() => offset = scroll.offset); });
  }
  @override
  void dispose() { scroll.dispose(); spin.dispose(); float.dispose(); super.dispose(); }
  void jump(GlobalKey key) {
    setState(() => menu = false);
    final c = key.currentContext;
    if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 900), curve: Curves.easeInOutCubic);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final wide = constraints.maxWidth > 850;
    final gutter = wide ? math.min(constraints.maxWidth * .075, 110.0) : 20.0;
    return Scaffold(body: Stack(children: [
      Positioned.fill(child: AnimatedBuilder(animation: spin, builder: (_, __) => CustomPaint(painter: StarGrid(spin.value)))),
      CustomScrollView(controller: scroll, slivers: [
        SliverToBoxAdapter(child: nav(wide, gutter)),
        SliverToBoxAdapter(child: hero(wide, gutter, constraints.maxWidth)),
        SliverToBoxAdapter(child: ticker()),
        SliverToBoxAdapter(child: aboutSection(wide, gutter)),
        SliverToBoxAdapter(child: workSection(wide, gutter)),
        SliverToBoxAdapter(child: gallerySection(wide, gutter)),
        SliverToBoxAdapter(child: journey(wide, gutter)),
        SliverToBoxAdapter(child: contactSection(wide, gutter)),
        SliverToBoxAdapter(child: footer()),
      ]),
      if (menu && !wide) Positioned(top: 72, left: 14, right: 14, child: mobileMenu()),
      if (offset > 500) Positioned(right: 20, bottom: 20, child: FloatingActionButton.small(
        backgroundColor: lime, foregroundColor: bg, onPressed: () => jump(home), child: const Icon(Icons.arrow_upward),
      )),
    ]));
  });

  Widget nav(bool wide, double gutter) => Container(
    padding: EdgeInsets.fromLTRB(gutter, 18, gutter, 12),
    color: bg.withValues(alpha: .94),
    child: Row(children: [
      const Text('N/', style: TextStyle(color: lime, fontSize: 27, fontWeight: FontWeight.w900, letterSpacing: -3)),
      const SizedBox(width: 9),
      const Text('NOVARYX', style: TextStyle(color: Colors.white, fontSize: 11, letterSpacing: 3, fontWeight: FontWeight.w900)),
      const Spacer(),
      if (wide) ...[
        navLink('HOME', home), navLink('ABOUT', about), navLink('WORK', work), navLink('GALLERY', gallery), navLink('CONTACT', contact),
        const SizedBox(width: 12),
        Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(border: Border.all(color: lime.withValues(alpha: .35)), borderRadius: BorderRadius.circular(30)), child: const Text('AVAILABLE FOR IDEAS ↗', style: TextStyle(color: lime, fontSize: 8, letterSpacing: 1))),
      ] else IconButton(onPressed: () => setState(() => menu = !menu), icon: Icon(menu ? Icons.close : Icons.menu, color: Colors.white)),
    ]),
  );
  Widget navLink(String s, GlobalKey k) => TextButton(onPressed: () => jump(k), child: Text(s, style: const TextStyle(color: Color(0xFFADB6AE), fontSize: 9, letterSpacing: 1.3)));
  Widget mobileMenu() => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF101713), border: Border.all(color: lime.withValues(alpha: .3)), borderRadius: BorderRadius.circular(14)), child: Column(children: [
    menuLink('HOME', home), menuLink('ABOUT', about), menuLink('WORK', work), menuLink('GALLERY', gallery), menuLink('CONTACT', contact),
  ]));
  Widget menuLink(String s, GlobalKey k) => TextButton(onPressed: () => jump(k), child: Align(alignment: Alignment.centerLeft, child: Text(s, style: const TextStyle(color: Colors.white, letterSpacing: 2))));

  Widget hero(bool wide, double gutter, double width) => Container(
    key: home,
    padding: EdgeInsets.fromLTRB(gutter, wide ? 48 : 25, gutter, 75),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Icon(Icons.circle, size: 7, color: lime), const SizedBox(width: 9), const Text('PORTFOLIO / 2026', style: TextStyle(color: lime, fontSize: 9, letterSpacing: 2)), const Spacer(), const Text('SCROLL TO EXPLORE ↓', style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1.2))]),
      SizedBox(height: wide ? 27 : 18),
      Text('I HATE\nBORING.', style: TextStyle(fontSize: wide ? 100 : 61, height: .82, letterSpacing: wide ? -8 : -5, fontWeight: FontWeight.w900)),
      const SizedBox(height: 24),
      if (wide) Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(flex: 8, child: introCopy(true)),
        const SizedBox(width: 42),
        Expanded(flex: 12, child: desktopWindow()),
      ]) else Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        desktopWindow(),
        const SizedBox(height: 27),
        introCopy(false),
      ]),
    ]),
  );

  Widget introCopy(bool wide) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('HI, I’M ZAKARIA.', style: TextStyle(color: lime, fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.w900)),
    const SizedBox(height: 13),
    Text('I build things\nthat move us forward.', style: TextStyle(fontSize: wide ? 36 : 31, height: 1.06, letterSpacing: -1.7, fontWeight: FontWeight.w800)),
    const SizedBox(height: 15),
    const Text('Computer Science student in China. Developer. Product builder. Curious about AI, robotics and the future we can create with code.', style: TextStyle(color: muted, fontSize: 13, height: 1.85)),
    const SizedBox(height: 21),
    Wrap(spacing: 9, runSpacing: 9, children: [
      action('SEE WHAT I BUILD ↘', () => jump(work), true),
      action('MEET THE HUMAN', () => jump(about), false),
    ]),
    const SizedBox(height: 23),
    const Text('C / PYTHON / FLUTTER / FIREBASE / AI', style: TextStyle(color: Color(0xFF768178), fontSize: 8, letterSpacing: 1.2)),
  ]);

  Widget desktopWindow() => LayoutBuilder(builder: (context, constraints) {
    final wide = constraints.maxWidth > 700;
    return AnimatedBuilder(animation: float, builder: (_, __) {
      final bob = math.sin(float.value * math.pi) * 3;
      return Transform.translate(offset: Offset(0, bob), child: Container(
        height: wide ? 570 : 440,
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: lime.withValues(alpha: .35)),
          boxShadow: [BoxShadow(color: lime.withValues(alpha: .12), blurRadius: 55), const BoxShadow(color: Colors.black, blurRadius: 38, offset: Offset(0, 25))],
        ),
        child: Stack(fit: StackFit.expand, children: [
          Image.asset('assets/images/workspace.png', fit: BoxFit.cover, alignment: Alignment.center),
          DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
            begin: Alignment.centerLeft, end: Alignment.centerRight,
            colors: [bg.withValues(alpha: .94), bg.withValues(alpha: .62), bg.withValues(alpha: .08)],
            stops: const [0, .48, 1],
          ))),
          DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
            begin: Alignment.bottomCenter, end: Alignment.topCenter,
            colors: [bg.withValues(alpha: .72), Colors.transparent], stops: const [0, .62],
          ))),
          Positioned(left: wide ? 34 : 18, top: 22, child: Row(children: [
            Container(width: 7, height: 7, decoration: const BoxDecoration(color: lime, shape: BoxShape.circle, boxShadow: [BoxShadow(color: lime, blurRadius: 10)])),
            const SizedBox(width: 9),
            const Text('ZAKARIA’S WORKSPACE  /  LIVE', style: TextStyle(color: lime, fontSize: 8, letterSpacing: 2, fontWeight: FontWeight.w900)),
          ])),
          Positioned(left: wide ? 42 : 20, bottom: wide ? 42 : 24, width: wide ? math.min(constraints.maxWidth * .53, 540) : constraints.maxWidth - 40, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('HEY, I’M', style: TextStyle(color: lime, fontSize: wide ? 13 : 10, letterSpacing: 3, fontWeight: FontWeight.w900)),
            SizedBox(height: wide ? 10 : 7),
            Text('ZAKARIA\nFAHSI.', style: TextStyle(color: Colors.white, fontSize: wide ? 76 : 48, height: .84, letterSpacing: wide ? -5 : -3, fontWeight: FontWeight.w900)),
            SizedBox(height: wide ? 16 : 11),
            Text('I turn curiosity into products — from code and cloud systems to AI-powered ideas.', style: TextStyle(color: Colors.white.withValues(alpha: .86), fontSize: wide ? 14 : 11, height: 1.7)),
            SizedBox(height: wide ? 20 : 14),
            Wrap(spacing: 9, runSpacing: 8, children: [
              action('EXPLORE MY WORK ↘', () => jump(work), true),
              action('MY STORY', () => jump(about), false),
            ]),
          ])),
          Positioned(right: 18, top: 22, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7), decoration: BoxDecoration(color: bg.withValues(alpha: .65), border: Border.all(color: lime.withValues(alpha: .35)), borderRadius: BorderRadius.circular(4)), child: const Text('C / PYTHON / FLUTTER / AI', style: TextStyle(color: Colors.white, fontSize: 7, letterSpacing: 1)))),
          Positioned(right: 20, bottom: 20, child: AnimatedBuilder(animation: spin, builder: (_, __) => Transform.rotate(angle: spin.value * math.pi * 2, child: Container(width: 42, height: 42, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: lime.withValues(alpha: .6))), child: const Icon(Icons.arrow_downward, color: lime, size: 17))))),
        ]),
      ));
    });
  });
  Widget _dot(Color c) => Container(width: 8, height: 8, decoration: BoxDecoration(color: c, shape: BoxShape.circle));
  Widget _code(String key, String value, Color color) => Padding(padding: const EdgeInsets.only(left: 14, bottom: 6), child: RichText(text: TextSpan(style: const TextStyle(fontSize: 9, fontFamily: 'monospace'), children: [
    TextSpan(text: '$key: ', style: const TextStyle(color: Color(0xFF9DA9A1))), TextSpan(text: value, style: TextStyle(color: color)), const TextSpan(text: ',', style: TextStyle(color: muted)),
  ])));

  Widget ticker() => Container(margin: const EdgeInsets.symmetric(vertical: 8), padding: const EdgeInsets.symmetric(vertical: 18), decoration: BoxDecoration(border: Border.symmetric(horizontal: BorderSide(color: Colors.white.withValues(alpha: .1)))), child: const Center(child: Text('CURIOSITY ✳ CODE ✳ CREATE ✳ REPEAT ✳ CURIOSITY ✳ CODE ✳ CREATE', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF7B877E), fontSize: 9, letterSpacing: 2))));

  Widget aboutSection(bool wide, double gutter) => Container(key: about, padding: EdgeInsets.fromLTRB(gutter, 95, gutter, 95), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    sectionLabel('01 / THE PERSON BEHIND THE PIXELS'),
    const SizedBox(height: 25),
    if (wide) Row(crossAxisAlignment: CrossAxisAlignment.center, children: [Expanded(flex: 9, child: avatarPortrait()), const SizedBox(width: 60), Expanded(flex: 11, child: aboutCopy())])
    else Column(children: [avatarPortrait(), const SizedBox(height: 32), aboutCopy()]),
  ]));

  Widget avatarPortrait() => AnimatedBuilder(animation: float, builder: (_, __) => Container(
    height: 420, alignment: Alignment.bottomCenter,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: const Color(0xFF131B15), border: Border.all(color: lime.withValues(alpha: .22)), boxShadow: [BoxShadow(color: lime.withValues(alpha: .06 + float.value * .04), blurRadius: 50)]),
    child: Stack(children: [
      Positioned.fill(child: ClipRRect(borderRadius: BorderRadius.circular(8), child: CustomPaint(painter: PortraitGrid()))),
      Positioned.fill(child: Image.asset('assets/images/portfolioimage.png', fit: BoxFit.contain, alignment: Alignment.bottomCenter, errorBuilder: (_, __, ___) => const Icon(Icons.person, size: 150, color: lime))),
      Positioned(left: 15, top: 15, child: label('IDENTITY / 001')),
      Positioned(right: 15, bottom: 15, child: label('ZAKARIA FAHSI')),
    ]),
  ));

  Widget aboutCopy() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('MORE THAN\nJUST A DEVELOPER.', style: TextStyle(fontSize: 40, height: 1, letterSpacing: -2.5, fontWeight: FontWeight.w900)),
    const SizedBox(height: 20),
    const Text('I’m Zakaria — a Moroccan computer science student in Chongqing, China. I started coding at 10, and I’ve been chasing the next challenge ever since.', style: TextStyle(color: muted, fontSize: 14, height: 1.9)),
    const SizedBox(height: 13),
    const Text('From C and Python to Flutter, Firebase and AI prompting, I love connecting different fields to build useful products. I’m especially excited by intelligent systems, robotics and ideas that feel a little impossible at first.', style: TextStyle(color: muted, fontSize: 14, height: 1.9)),
    const SizedBox(height: 23),
    const Wrap(spacing: 8, runSpacing: 8, children: [_Skill('MOROCCO 🇲🇦'), _Skill('CQUPT · CHINA 🇨🇳'), _Skill('CS STUDENT'), _Skill('PRODUCT BUILDER'), _Skill('AI EXPLORER')]),
  ]);

  Widget workSection(bool wide, double gutter) => Container(key: work, color: const Color(0xFF0B100D), padding: EdgeInsets.fromLTRB(gutter, 95, gutter, 95), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    sectionLabel('02 / THINGS I’VE PUT INTO MOTION'),
    const SizedBox(height: 22),
    Text('IDEAS, MEET\nEXECUTION.', style: TextStyle(fontSize: wide ? 62 : 42, height: .95, letterSpacing: -4, fontWeight: FontWeight.w900)),
    const SizedBox(height: 16),
    const Text('A few products and experiments from my builder journey.', style: TextStyle(color: muted, fontSize: 13)),
    const SizedBox(height: 35),
    LayoutBuilder(builder: (_, c) {
      final columns = c.maxWidth > 900 ? 3 : c.maxWidth > 580 ? 2 : 1;
      return GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: columns, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: columns == 1 ? 1.3 : .9, children: const [
        _ProjectCard('01', 'BRIKOOL', 'A home-services marketplace', 'FLUTTER / FIREBASE', Color(0xFF294B31), 'B'),
        _ProjectCard('02', 'FYCO', 'A fashion e-commerce experience', 'COMMERCE / ANALYTICS', Color(0xFF573A32), 'F'),
        _ProjectCard('03', 'LOCATION ANDALOUS', 'A modern car-rental platform', 'FLUTTER / FIREBASE', Color(0xFF34465D), 'A'),
      ]);
    }),
  ]));

  Widget gallerySection(bool wide, double gutter) => Container(key: gallery, padding: EdgeInsets.fromLTRB(gutter, 95, gutter, 95), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    sectionLabel('03 / OUTSIDE THE CODE'),
    const SizedBox(height: 22),
    Text('A FEW FRAMES\nOF MY WORLD.', style: TextStyle(fontSize: wide ? 60 : 41, height: .95, letterSpacing: -3.5, fontWeight: FontWeight.w900)),
    const SizedBox(height: 13),
    const Text('A little personality behind the projects.', style: TextStyle(color: muted, fontSize: 13)),
    const SizedBox(height: 32),
    LayoutBuilder(builder: (_, c) {
      if (c.maxWidth > 750) return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(flex: 6, child: galleryFrame('THE BUILDER', 'Portrait / avatar', Alignment.topCenter, 350)),
        const SizedBox(width: 14),
        Expanded(flex: 5, child: Padding(padding: const EdgeInsets.only(top: 55), child: galleryFrame('THE THINKER', 'Curiosity in progress', Alignment.center, 285))),
        const SizedBox(width: 14),
        Expanded(flex: 5, child: galleryFrame('THE JOURNEY', 'Always exploring', Alignment.bottomCenter, 350)),
      ]);
      return Column(children: [
        galleryFrame('THE BUILDER', 'Portrait / avatar', Alignment.topCenter, 360),
        const SizedBox(height: 14), galleryFrame('THE THINKER', 'Curiosity in progress', Alignment.center, 300),
        const SizedBox(height: 14), galleryFrame('THE JOURNEY', 'Always exploring', Alignment.bottomCenter, 360),
      ]);
    }),
    const SizedBox(height: 14),
    const Text('AVATAR-BASED PREVIEW: REPLACE THESE WITH YOUR ORIGINAL PHOTOS TO MAKE THIS A PERSONAL PHOTO GALLERY.', style: TextStyle(color: Color(0xFF78847A), fontSize: 8, height: 1.6, letterSpacing: .8)),
  ]));

  Widget galleryFrame(String title, String subtitle, Alignment alignment, double height) => Container(height: height, clipBehavior: Clip.antiAlias, decoration: BoxDecoration(color: const Color(0xFF101614), borderRadius: BorderRadius.circular(7), border: Border.all(color: Colors.white.withValues(alpha: .12))), child: Stack(fit: StackFit.expand, children: [
    Image.asset('assets/images/portfolioimage.png', fit: BoxFit.cover, alignment: alignment),
    DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha: .82)]))),
    Positioned(left: 15, bottom: 16, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: lime, fontSize: 8, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5), Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
    ])),
  ]));

  Widget journey(bool wide, double gutter) => Container(color: const Color(0xFF0B100D), padding: EdgeInsets.fromLTRB(gutter, 95, gutter, 95), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    sectionLabel('04 / THE ROAD SO FAR'),
    const SizedBox(height: 22),
    Text('STARTED AT 10.\nSTILL JUST GETTING STARTED.', style: TextStyle(fontSize: wide ? 54 : 36, height: 1, letterSpacing: -3, fontWeight: FontWeight.w900)),
    const SizedBox(height: 35),
    const _Timeline('01', 'AGE 10', 'C programming', 'My first language. The start of a lifelong obsession with how technology works.'),
    const _Timeline('02', 'NEXT CHAPTER', 'Python & data analysis', 'Learning to work with data, explore patterns and think analytically.'),
    const _Timeline('03', 'EXPLORATION', 'Cybersecurity', 'A first look into digital security, vulnerabilities and protecting systems.'),
    const _Timeline('04', 'BUILDING PRODUCTS', 'Flutter · Dart · Firebase', 'Turning ideas into mobile and web products with real backends and user flows.'),
    const _Timeline('05', 'NOW · CHONGQING, CHINA', 'Computer Science & AI', 'Studying at CQUPT, developing AI prompting expertise and exploring robotics and intelligent systems.'),
  ]));

  Widget contactSection(bool wide, double gutter) => Container(key: contact, padding: EdgeInsets.fromLTRB(gutter, 100, gutter, 95), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    sectionLabel('05 / YOUR MOVE'),
    const SizedBox(height: 24),
    Text('GOT A BIG\nIDEA? LET’S\nBUILD IT.', style: TextStyle(fontSize: wide ? 82 : 54, height: .9, letterSpacing: -5, fontWeight: FontWeight.w900)),
    const SizedBox(height: 20),
    const Text('I’m always interested in ambitious projects, creative collaborations and conversations about what comes next.', style: TextStyle(color: muted, fontSize: 14, height: 1.8)),
    const SizedBox(height: 25),
    action('SAY HELLO ↗', () {}, true),
    const SizedBox(height: 12),
    const Text('CONTACT LINK WILL BE CONNECTED BEFORE LAUNCH', style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1.2)),
  ]));

  Widget sectionLabel(String s) => Row(children: [Container(width: 24, height: 1, color: lime), const SizedBox(width: 10), Text(s, style: const TextStyle(color: lime, fontSize: 9, letterSpacing: 1.6, fontWeight: FontWeight.w800))]);
  Widget label(String s) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), decoration: BoxDecoration(color: const Color(0xDD080C09), border: Border.all(color: lime.withValues(alpha: .3)), borderRadius: BorderRadius.circular(3)), child: Text(s, style: const TextStyle(color: lime, fontSize: 8, letterSpacing: 1.2)));
  Widget action(String s, VoidCallback f, bool filled) => ElevatedButton(onPressed: f, style: ElevatedButton.styleFrom(backgroundColor: filled ? lime : Colors.transparent, foregroundColor: filled ? bg : Colors.white, elevation: 0, side: filled ? BorderSide.none : BorderSide(color: Colors.white.withValues(alpha: .3)), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))), child: Text(s, style: const TextStyle(fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.w900)));
  Widget footer() => Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 30), child: Row(children: [const Text('N/ NOVARYX', style: TextStyle(color: lime, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2)), const Spacer(), const Text('MADE WITH CURIOSITY · © 2026', style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1))]));
}

class _Metric extends StatelessWidget {
  final String value, label;
  const _Metric(this.value, this.label);
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(value, style: const TextStyle(color: lime, fontSize: 18, fontWeight: FontWeight.w900)),
    Text(label, style: const TextStyle(color: muted, fontSize: 7, letterSpacing: 1)),
  ]);
}
class _Skill extends StatelessWidget {
  final String label;
  const _Skill(this.label);
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9), decoration: BoxDecoration(border: Border.all(color: lime.withValues(alpha: .22)), borderRadius: BorderRadius.circular(3)), child: Text(label, style: const TextStyle(color: Color(0xFFB9C2BA), fontSize: 8, letterSpacing: 1)));
}
class _ProjectCard extends StatefulWidget {
  final String number, name, description, stack, glyph;
  final Color color;
  const _ProjectCard(this.number, this.name, this.description, this.stack, this.color, this.glyph);
  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}
class _ProjectCardState extends State<_ProjectCard> {
  bool hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(onEnter: (_) => setState(() => hover = true), onExit: (_) => setState(() => hover = false), child: AnimatedContainer(
    duration: const Duration(milliseconds: 260),
    transform: Matrix4.translationValues(0, hover ? -8 : 0, 0),
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(color: const Color(0xFF111815), borderRadius: BorderRadius.circular(7), border: Border.all(color: hover ? lime.withValues(alpha: .65) : Colors.white.withValues(alpha: .1)), boxShadow: hover ? [BoxShadow(color: lime.withValues(alpha: .09), blurRadius: 30)] : []),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Text(widget.number, style: const TextStyle(color: muted, fontSize: 9)), const Spacer(), Icon(Icons.arrow_outward, color: hover ? lime : muted)]),
      const Spacer(),
      Container(height: 125, width: double.infinity, decoration: BoxDecoration(gradient: LinearGradient(colors: [widget.color, bg]), borderRadius: BorderRadius.circular(5)), child: Center(child: Text(widget.glyph, style: TextStyle(color: Colors.white.withValues(alpha: .13), fontSize: 115, fontWeight: FontWeight.w900)))),
      const SizedBox(height: 20),
      Text(widget.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -1)),
      const SizedBox(height: 8),
      Text(widget.description, style: const TextStyle(color: muted, fontSize: 11)),
      const Spacer(),
      Text(widget.stack, style: const TextStyle(color: lime, fontSize: 8, letterSpacing: 1.3)),
    ]),
  ));
}
class _Timeline extends StatelessWidget {
  final String number, date, title, description;
  const _Timeline(this.number, this.date, this.title, this.description);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 25), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    SizedBox(width: 42, child: Text(number, style: const TextStyle(color: lime, fontSize: 11, fontWeight: FontWeight.w900))),
    Expanded(child: Container(padding: const EdgeInsets.only(left: 19, bottom: 5), decoration: const BoxDecoration(border: Border(left: BorderSide(color: Color(0xFF405044)))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(date, style: const TextStyle(color: muted, fontSize: 8, letterSpacing: 1.5)),
      const SizedBox(height: 7),
      Text(title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      Text(description, style: const TextStyle(color: muted, fontSize: 12, height: 1.7)),
    ]))),
  ]));
}
class StarGrid extends CustomPainter {
  final double phase;
  StarGrid(this.phase);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = lime.withValues(alpha: .035)..strokeWidth = .6;
    const step = 58.0;
    final drift = phase * step;
    for (double x = -step + drift; x < size.width + step; x += step) { canvas.drawLine(Offset(x, 0), Offset(x, size.height), p); }
    for (double y = -step + drift; y < size.height + step; y += step) { canvas.drawLine(Offset(0, y), Offset(size.width, y), p); }
    for (int i = 0; i < 55; i++) {
      final x = (i * 139.7) % size.width;
      final y = ((i * 81.3) + phase * 40) % size.height;
      final dot = Paint()..color = lime.withValues(alpha: .06 + .1 * (.5 + .5 * math.sin(phase * math.pi * 2 + i)));
      canvas.drawCircle(Offset(x, y), i % 8 == 0 ? 1.4 : .7, dot);
    }
  }
  @override
  bool shouldRepaint(covariant StarGrid oldDelegate) => oldDelegate.phase != phase;
}
class PortraitGrid extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = lime.withValues(alpha: .06)..strokeWidth = .5;
    for (double x = 0; x < size.width; x += 32) { canvas.drawLine(Offset(x, 0), Offset(x, size.height), p); }
    for (double y = 0; y < size.height; y += 32) { canvas.drawLine(Offset(0, y), Offset(size.width, y), p); }
  }
  @override
  bool shouldRepaint(covariant PortraitGrid oldDelegate) => false;
}