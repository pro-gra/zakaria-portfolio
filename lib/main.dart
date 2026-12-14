import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/material.dart';

void main() => runApp(const ZakariaPortfolioApp());

const ink = Color(0xFF080A0C);
const panel = Color(0xFF111519);
const lime = Color(0xFFB8FF5C);
const muted = Color(0xFF92999E);

class ZakariaPortfolioApp extends StatelessWidget {
  const ZakariaPortfolioApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Zakaria Fahsi — Portfolio',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ink,
      colorScheme: const ColorScheme.dark(primary: lime, surface: ink),
      useMaterial3: true,
    ),
    home: const PortfolioHome(),
  );
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});
  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> with SingleTickerProviderStateMixin {
  final scroll = ScrollController();
  final projectsKey = GlobalKey();
  final aboutKey = GlobalKey();
  final contactKey = GlobalKey();
  late final AnimationController orbit;
  bool menuOpen = false;

  @override
  void initState() {
    super.initState();
    orbit = AnimationController(vsync: this, duration: const Duration(seconds: 28))..repeat();
  }
  @override
  void dispose() { orbit.dispose(); scroll.dispose(); super.dispose(); }

  void go(GlobalKey key) {
    setState(() => menuOpen = false);
    final c = key.currentContext;
    if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 850), curve: Curves.easeInOutCubic);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth >= 900;
      return Stack(children: [
        Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
          gradient: RadialGradient(center: const Alignment(0.72, -0.65), radius: 1.1, colors: [const Color(0xFF18221A).withOpacity(.48), ink, ink], stops: const [0, .52, 1]),
        ))),
        CustomScrollView(controller: scroll, slivers: [
          SliverToBoxAdapter(child: _nav(wide)),
          SliverToBoxAdapter(child: _hero(wide, constraints.maxWidth)),
          SliverToBoxAdapter(child: _ticker()),
          SliverToBoxAdapter(child: _projects(wide)),
          SliverToBoxAdapter(child: _about(wide)),
          SliverToBoxAdapter(child: _contact(wide)),
          SliverToBoxAdapter(child: _footer()),
        ]),
        if (!wide && menuOpen) Positioned(top: 76, left: 18, right: 18, child: _mobileMenu()),
      ]);
    }),
  );

  Widget _nav(bool wide) => Padding(
    padding: EdgeInsets.symmetric(horizontal: wide ? 64 : 22, vertical: 22),
    child: Row(children: [
      const Text('ZF.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: -2, color: lime)),
      const Spacer(),
      if (wide) ...[
        _navItem('HOME', () => scroll.animateTo(0, duration: const Duration(milliseconds: 700), curve: Curves.easeOut)),
        _navItem('PROJECTS', () => go(projectsKey)),
        _navItem('ABOUT', () => go(aboutKey)),
        _navItem('CONTACT', () => go(contactKey)),
        const SizedBox(width: 26),
        _availability(),
      ] else IconButton(onPressed: () => setState(() => menuOpen = !menuOpen), icon: Icon(menuOpen ? Icons.close : Icons.menu, color: Colors.white, size: 27)),
    ]),
  );

  Widget _navItem(String text, VoidCallback tap) => TextButton(
    onPressed: tap,
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 10), child: Text(text, style: const TextStyle(color: Color(0xFFB8BEC1), fontSize: 10, letterSpacing: 1.8, fontWeight: FontWeight.w700))),
  );

  Widget _availability() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
    decoration: BoxDecoration(border: Border.all(color: lime.withOpacity(.35)), borderRadius: BorderRadius.circular(30)),
    child: const Row(children: [Icon(Icons.circle, size: 7, color: lime), SizedBox(width: 9), Text('OPEN TO OPPORTUNITIES', style: TextStyle(fontSize: 9, letterSpacing: 1.2, color: Colors.white))]),
  );

  Widget _mobileMenu() => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: const Color(0xFF151A1D), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _mobileItem('HOME', () { setState(() => menuOpen = false); scroll.animateTo(0, duration: const Duration(milliseconds: 600), curve: Curves.easeOut); }),
      _mobileItem('PROJECTS', () => go(projectsKey)),
      _mobileItem('ABOUT', () => go(aboutKey)),
      _mobileItem('CONTACT', () => go(contactKey)),
    ]),
  );
  Widget _mobileItem(String t, VoidCallback f) => TextButton(onPressed: f, style: TextButton.styleFrom(alignment: Alignment.centerLeft, padding: const EdgeInsets.symmetric(vertical: 13)), child: Text(t, style: const TextStyle(color: Colors.white, letterSpacing: 2, fontWeight: FontWeight.bold)));

  Widget _hero(bool wide, double width) {
    final horizontal = wide ? 64.0 : 24.0;
    return Padding(
      padding: EdgeInsets.fromLTRB(horizontal, wide ? 62 : 42, horizontal, wide ? 104 : 74),
      child: wide ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(flex: 11, child: _heroCopy(wide)),
        const SizedBox(width: 12),
        Expanded(flex: 9, child: SizedBox(height: 520, child: _orb())),
      ]) : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(height: math.min(width * .82, 390), child: _orb()),
        const SizedBox(height: 18),
        _heroCopy(wide),
      ]),
    );
  }

  Widget _heroCopy(bool wide) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Container(width: 28, height: 1, color: lime), const SizedBox(width: 12), const Text('SOFTWARE DEVELOPER  /  BUILDER', style: TextStyle(color: lime, fontSize: 10, letterSpacing: 2.1, fontWeight: FontWeight.w700))]),
    const SizedBox(height: 27),
    Text('I BUILD', style: TextStyle(fontSize: wide ? 76 : 54, height: .92, fontWeight: FontWeight.w900, letterSpacing: wide ? -5 : -3)),
    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text('WHAT’S', style: TextStyle(fontSize: wide ? 76 : 54, height: .98, fontWeight: FontWeight.w900, letterSpacing: wide ? -5 : -3)),
      const SizedBox(width: 12),
      Padding(padding: const EdgeInsets.only(bottom: 9), child: Text('NEXT.', style: TextStyle(fontSize: wide ? 76 : 54, height: .98, fontWeight: FontWeight.w900, letterSpacing: wide ? -5 : -3, color: lime))),
    ]),
    const SizedBox(height: 25),
    ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: const Text('I’m Zakaria — a computer science student and product builder exploring the intersection of software, AI and robotics. I turn ambitious ideas into real things.', style: TextStyle(color: muted, fontSize: 15, height: 1.85))),
    const SizedBox(height: 32),
    Wrap(spacing: 12, runSpacing: 12, children: [
      _primaryButton('EXPLORE MY WORK', () => go(projectsKey)),
      _outlineButton('LET’S CONNECT', () => go(contactKey)),
    ]),
    const SizedBox(height: 54),
    Wrap(spacing: 34, runSpacing: 16, children: const [
      _Meta(label: 'FOCUS', value: 'AI · SOFTWARE · ROBOTICS'),
      _Meta(label: 'BASED IN', value: 'CHONGQING, CHINA'),
    ]),
  ]);

  Widget _orb() => AnimatedBuilder(
    animation: orbit,
    builder: (context, child) {
      final phase = orbit.value * math.pi * 2;
      final bob = math.sin(phase) * 7;
      final pulse = 1 + math.sin(phase) * .012;
      return LayoutBuilder(builder: (context, constraints) {
        final side = math.min(constraints.maxWidth, constraints.maxHeight) * .78;
        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              width: side,
              height: side,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  lime.withOpacity(.16),
                  const Color(0xFF16251A).withOpacity(.35),
                  Colors.transparent,
                ], stops: const [0, .58, 1]),
                border: Border.all(color: lime.withOpacity(.13)),
                boxShadow: [BoxShadow(color: lime.withOpacity(.10), blurRadius: 65, spreadRadius: 12)],
              ),
            ),
            Transform.rotate(
              angle: phase * .16,
              child: Container(
                width: side * 1.22,
                height: side * .48,
                decoration: BoxDecoration(
                  border: Border.all(color: lime.withOpacity(.48), width: 1.2),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            Transform.translate(
              offset: Offset(0, bob),
              child: Transform.scale(
                scale: pulse,
                child: Image.asset(
                  'assets/images/zakaria_avatar.webp',
                  fit: BoxFit.contain,
                  alignment: Alignment.bottomCenter,
                  errorBuilder: (context, error, stack) => const Center(
                    child: Text('ADD YOUR AVATAR ASSETS/IMAGES/ZAKARIA_AVATAR.WEBP',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: lime, fontSize: 10, letterSpacing: 1.4)),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 4,
              top: constraints.maxHeight * .18,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
                decoration: BoxDecoration(
                  color: const Color(0xDD101713),
                  border: Border.all(color: lime.withOpacity(.35)),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(.3), blurRadius: 24)],
                ),
                child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('ZAKARIA FAHSI', style: TextStyle(color: lime, fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
                  SizedBox(height: 5),
                  Text('CS STUDENT  ·  BUILDER', style: TextStyle(color: Colors.white, fontSize: 8, letterSpacing: 1)),
                ]),
              ),
            ),
          ],
        );
      });
    },
  );

  Widget _ticker() => Container(
    padding: const EdgeInsets.symmetric(vertical: 18),
    decoration: BoxDecoration(border: Border.symmetric(horizontal: BorderSide(color: Colors.white.withOpacity(.08)))),
    child: const Center(child: Text('IDEAS INTO PRODUCTS     ✳     SOFTWARE WITH PURPOSE     ✳     BUILDING THE FUTURE     ✳', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF697176), fontSize: 9, letterSpacing: 2.2, height: 1.8))),
  );

  Widget _projects(bool wide) => Container(
    key: projectsKey,
    padding: EdgeInsets.fromLTRB(wide ? 64 : 22, 100, wide ? 64 : 22, 100),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _eyebrow('01 / SELECTED WORK'),
      const SizedBox(height: 18),
      Text('MADE TO\nMATTER.', style: TextStyle(fontSize: wide ? 66 : 46, height: .95, letterSpacing: -3.5, fontWeight: FontWeight.w900)),
      const SizedBox(height: 42),
      GridView.count(
        crossAxisCount: wide ? 3 : 1,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: wide ? .83 : 1.22,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          _ProjectCard(number: '01', name: 'BRIKOOL', type: 'SERVICE MARKETPLACE', description: 'Connecting people with trusted local professionals through a digital service platform.', tags: 'FLUTTER  ·  FIREBASE', color: Color(0xFF203A2C), symbol: 'B'),
          _ProjectCard(number: '02', name: 'FYCO', type: 'E-COMMERCE', description: 'A fashion commerce experience focused on product storytelling and a clean shopping journey.', tags: 'WEB  ·  COMMERCE', color: Color(0xFF3B2C28), symbol: 'F'),
          _ProjectCard(number: '03', name: 'LOCATION\nANDALOUS', type: 'CAR RENTAL PLATFORM', description: 'A modern vehicle rental experience with availability search and booking workflows.', tags: 'FLUTTER  ·  FIREBASE', color: Color(0xFF292D3D), symbol: 'A'),
        ],
      ),
    ]),
  );

  Widget _about(bool wide) => Container(
    key: aboutKey,
    color: const Color(0xFF0D1113),
    padding: EdgeInsets.symmetric(horizontal: wide ? 64 : 22, vertical: 96),
    child: wide ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: _eyebrow('02 / THE MINDSET')),
      Expanded(flex: 3, child: _aboutText()),
    ]) : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_eyebrow('02 / THE MINDSET'), const SizedBox(height: 30), _aboutText()]),
  );
  Widget _aboutText() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('FROM MY FIRST LINE OF C\nTO BUILDING WHAT’S NEXT.', style: TextStyle(fontSize: 36, height: 1.1, letterSpacing: -1.7, fontWeight: FontWeight.w800)),
    const SizedBox(height: 22),
    const Text('My journey with technology started when I was 10 years old, writing C and discovering how code can turn ideas into something real. That curiosity kept pulling me into new fields. Today, I’m a Computer Science student at CQUPT in Chongqing, China, building products while continuing to explore the technologies shaping the future.', style: TextStyle(color: muted, fontSize: 14, height: 1.9)),
    const SizedBox(height: 38),
    _journeyStep('01', 'AGE 10  /  THE FIRST LINE', 'C programming', 'I began with C, developing my foundations in logic, problem-solving and the fundamentals of programming.'),
    _journeyStep('02', 'NEXT  /  DATA & AUTOMATION', 'Python', 'I moved into Python and explored data analysis, learning to work with information, find patterns and turn data into insight.'),
    _journeyStep('03', 'EXPLORATION  /  SECURITY', 'Cybersecurity', 'I explored the fundamentals of cybersecurity and developed an appreciation for how systems can be protected and understood.'),
    _journeyStep('04', 'BUILDING  /  PRODUCTS & CLOUD', 'Flutter · Dart · Firebase', 'I brought my skills into product development, building cross-platform experiences and learning to connect applications to real backend services with Firebase.'),
    _journeyStep('05', 'NOW  /  AI & COMPUTER SCIENCE', 'AI prompting · Computer Science', 'I’ve developed strong AI prompting skills and use AI as a practical tool for thinking, building and accelerating workflows. I’m currently studying Computer Science at CQUPT in China, with a growing focus on AI, robotics and ambitious technology products.'),
    const SizedBox(height: 30),
    Wrap(spacing: 9, runSpacing: 9, children: const [_Tag('C & PYTHON'), _Tag('DATA ANALYSIS'), _Tag('CYBERSECURITY FUNDAMENTALS'), _Tag('FLUTTER & DART'), _Tag('FIREBASE'), _Tag('AI PROMPTING'), _Tag('COMPUTER SCIENCE'), _Tag('ROBOTICS')]),
  ]);

  Widget _journeyStep(String number, String label, String title, String description) => Padding(
    padding: const EdgeInsets.only(bottom: 25),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: 42, child: Text(number, style: const TextStyle(color: lime, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2))),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(color: Color(0xFF687176), fontSize: 8, letterSpacing: 1.5, fontWeight: FontWeight.w700)),
        const SizedBox(height: 7),
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800, letterSpacing: -.4)),
        const SizedBox(height: 7),
        Text(description, style: const TextStyle(color: muted, fontSize: 12, height: 1.75)),
      ])),
    ]),
  );

  Widget _contact(bool wide) => Container(
    key: contactKey,
    padding: EdgeInsets.fromLTRB(wide ? 64 : 22, 100, wide ? 64 : 22, 100),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _eyebrow('03 / WHAT’S NEXT'),
      const SizedBox(height: 22),
      Text('HAVE A GOOD\nIDEA? LET’S\nBUILD IT.', style: TextStyle(fontSize: wide ? 70 : 48, height: .98, letterSpacing: -3.5, fontWeight: FontWeight.w900)),
      const SizedBox(height: 28),
      const Text('Open to collaborations, ambitious ideas and conversations about technology.', style: TextStyle(color: muted, fontSize: 14, height: 1.8)),
      const SizedBox(height: 28),
      _primaryButton('START A CONVERSATION  ↗', () {}),
      const SizedBox(height: 50),
      const Text('CONTACT LINK WILL BE ADDED BEFORE LAUNCH', style: TextStyle(color: Color(0xFF687176), fontSize: 9, letterSpacing: 1.5)),
    ]),
  );

  Widget _footer() => Padding(
    padding: EdgeInsets.fromLTRB(24, 24, 24, 30),
    child: Row(children: [
      const Text('ZF.', style: TextStyle(color: lime, fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -1)),
      const Spacer(),
      const Text('DESIGNED & BUILT WITH INTENTION  ·  2026', style: TextStyle(color: Color(0xFF687176), fontSize: 8, letterSpacing: 1.2)),
    ]),
  );

  Widget _eyebrow(String s) => Text(s, style: const TextStyle(color: lime, fontSize: 10, letterSpacing: 2.1, fontWeight: FontWeight.w700));
  Widget _primaryButton(String text, VoidCallback tap) => ElevatedButton(onPressed: tap, style: ElevatedButton.styleFrom(backgroundColor: lime, foregroundColor: ink, padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 19), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3))), child: Text(text, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.3)));
  Widget _outlineButton(String text, VoidCallback tap) => OutlinedButton(onPressed: tap, style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: BorderSide(color: Colors.white.withOpacity(.25)), padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 19), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3))), child: Text(text, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.3)));
}

class _Meta extends StatelessWidget {
  final String label, value;
  const _Meta({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(color: Color(0xFF687176), fontSize: 9, letterSpacing: 1.6)),
    const SizedBox(height: 8),
    Text(value, style: const TextStyle(color: Colors.white, fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.w700)),
  ]);
}

class _ProjectCard extends StatelessWidget {
  final String number, name, type, description, tags, symbol;
  final Color color;
  const _ProjectCard({required this.number, required this.name, required this.type, required this.description, required this.tags, required this.color, required this.symbol});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(color: panel, border: Border.all(color: Colors.white.withOpacity(.08)), borderRadius: BorderRadius.circular(5)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Text(number, style: const TextStyle(color: muted, fontSize: 10)), const Spacer(), const Icon(Icons.arrow_outward, color: muted, size: 16)]),
      const Spacer(),
      Container(height: 112, width: double.infinity, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4), gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [color, ink.withOpacity(.8)])), child: Center(child: Text(symbol, style: TextStyle(fontSize: 78, fontWeight: FontWeight.w900, color: Colors.white.withOpacity(.14), letterSpacing: -8)))),
      const SizedBox(height: 22),
      Text(type, style: const TextStyle(color: lime, fontSize: 8, letterSpacing: 1.7, fontWeight: FontWeight.bold)),
      const SizedBox(height: 9),
      Text(name, style: const TextStyle(fontSize: 24, height: 1, letterSpacing: -1, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      Text(description, style: const TextStyle(color: muted, fontSize: 11, height: 1.6)),
      const SizedBox(height: 18),
      Text(tags, style: const TextStyle(color: Color(0xFF687176), fontSize: 8, letterSpacing: 1.2)),
    ]),
  );
}

class _Tag extends StatelessWidget {
  final String text;
  const _Tag(this.text);
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), decoration: BoxDecoration(border: Border.all(color: Colors.white.withOpacity(.13)), borderRadius: BorderRadius.circular(3)), child: Text(text, style: const TextStyle(color: Color(0xFFB8BEC1), fontSize: 8, letterSpacing: 1.1)));
}

class OrbPainter extends CustomPainter {
  final double t;
  OrbPainter(this.t);
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * .52, size.height * .49);
    final radius = math.min(size.width, size.height) * .31;
    final glow = Paint()..shader = RadialGradient(colors: [lime.withOpacity(.15), lime.withOpacity(.035), Colors.transparent]).createShader(Rect.fromCircle(center: center, radius: radius * 2.2));
    canvas.drawCircle(center, radius * 2.2, glow);
    final sphere = Paint()..shader = RadialGradient(center: const Alignment(-.35, -.4), radius: .95, colors: [const Color(0xFFDAFFAA), const Color(0xFF77B83E), const Color(0xFF243B24), const Color(0xFF0A110D)], stops: const [0, .2, .58, 1]).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, sphere);
    final shade = Paint()..shader = RadialGradient(center: const Alignment(.7, .65), radius: .9, colors: [Colors.transparent, Colors.black.withOpacity(.78)]).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, shade);
    final ringPaint = Paint()..color = lime.withOpacity(.48)..style = PaintingStyle.stroke..strokeWidth = 1.1;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(t * math.pi * 2);
    canvas.transform((Float64List4()..setEntry(1, 1, .31)).values);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: radius * 3.3, height: radius * 3.3), ringPaint);
    canvas.restore();
    final ring2 = Paint()..color = Colors.white.withOpacity(.16)..style = PaintingStyle.stroke..strokeWidth = .7;
    canvas.drawOval(Rect.fromCenter(center: center, width: radius * 3.7, height: radius * 1.15), ring2);
    final dot = Offset(center.dx + math.cos(t * math.pi * 2) * radius * 1.65, center.dy + math.sin(t * math.pi * 2) * radius * .52);
    canvas.drawCircle(dot, 5, Paint()..color = lime);
    canvas.drawCircle(dot, 11, Paint()..color = lime.withOpacity(.17));
    final star = Paint()..color = Colors.white.withOpacity(.65);
    for (var i = 0; i < 28; i++) {
      final a = i * 2.399;
      final d = radius * (1.35 + .55 * math.sin(i * 7.1));
      canvas.drawCircle(Offset(center.dx + math.cos(a + t) * d, center.dy + math.sin(a + t) * d), i % 4 == 0 ? 1.5 : .7, star);
    }
  }
  @override
  bool shouldRepaint(covariant OrbPainter oldDelegate) => oldDelegate.t != t;
}

class Float64List4 {
  final values = Float64List(16);
  Float64List4() {
    for (var i = 0; i < 16; i++) {
      values[i] = i % 5 == 0 ? 1 : 0;
    }
  }
  void setEntry(int row, int column, double value) => values[column * 4 + row] = value;
}
