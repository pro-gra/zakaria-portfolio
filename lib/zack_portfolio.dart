import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _bg = Color(0xFF0C0C0C);
const _ink = Color(0xFFD7E2EA);
const _muted = Color(0xFF9AA5AD);
const _accent = Color(0xFFC7F36B);
const _workspace = 'assets/images/workspace.png';
const _office = 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=2400&q=90';
const _desk = 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1600&q=85';
const _city = 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=1600&q=85';

class NovaryxApp extends StatelessWidget {
  const NovaryxApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Zakaria Fahsi — Portfolio',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _bg,
      colorScheme: const ColorScheme.dark(primary: _accent, surface: _bg),
      textTheme: GoogleFonts.kanitTextTheme(ThemeData.dark().textTheme),
      useMaterial3: true,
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
  final _scroll = ScrollController();
  final _home = GlobalKey(), _about = GlobalKey(), _expertise = GlobalKey(), _projects = GlobalKey(), _gallery = GlobalKey(), _contact = GlobalKey();
  late final _marquee = AnimationController(vsync: this, duration: const Duration(seconds: 34))..repeat();
  late final _float = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);
  double _offset = 0;
  bool _menuOpen = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (mounted) setState(() => _offset = _scroll.offset);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _marquee.dispose();
    _float.dispose();
    super.dispose();
  }

  void _go(GlobalKey key) {
    setState(() => _menuOpen = false);
    final target = key.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 950), curve: Curves.easeInOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final wide = constraints.maxWidth >= 900;
    final pad = wide ? math.min(constraints.maxWidth * .075, 112.0) : 22.0;
    return Scaffold(
      body: Stack(children: [
        Positioned.fill(child: IgnorePointer(child: CustomPaint(painter: _GrainGrid(_offset)))),
        CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _hero(wide, pad, constraints.maxWidth)),
            SliverToBoxAdapter(child: _marqueeSection()),
            SliverToBoxAdapter(child: _aboutSection(wide, pad)),
            SliverToBoxAdapter(child: _expertiseSection(wide, pad)),
            SliverToBoxAdapter(child: _projectsSection(wide, pad)),
            SliverToBoxAdapter(child: _gallerySection(wide, pad)),
            SliverToBoxAdapter(child: _contactSection(wide, pad)),
            SliverToBoxAdapter(child: _footer(pad)),
          ],
        ),
        if (_menuOpen && !wide) Positioned(top: 75, left: 16, right: 16, child: _mobileMenu()),
        if (_offset > 600) Positioned(right: 22, bottom: 22, child: FloatingActionButton.small(
          backgroundColor: _accent, foregroundColor: _bg, onPressed: () => _go(_home),
          child: const Icon(Icons.arrow_upward_rounded),
        )),
      ]),
    );
  });

  Widget _hero(bool wide, double pad, double width) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = wide
        ? screenHeight.clamp(760.0, 1040.0).toDouble()
        : screenHeight.clamp(760.0, 980.0).toDouble();

    // The portrait is now the visual focus. Copy sits in its own dark,
    // readable zone instead of being layered across the face.
    return SizedBox(
      key: _home,
      height: heroHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: _bg),
          if (wide) ...[
            Positioned(
              top: 0,
              right: 0,
              bottom: 0,
              width: width * .76,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 1.09, end: 1),
                duration: const Duration(milliseconds: 1500),
                curve: Curves.easeOutCubic,
                builder: (context, scale, child) => Transform.scale(
                  scale: scale,
                  alignment: Alignment.centerRight,
                  child: child,
                ),
                child: Transform.translate(
                  offset: Offset(0, -math.min(_offset * .045, 42).toDouble()),
                  child: Image.asset(
                    _workspace,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    errorBuilder: (_, __, ___) =>
                        Container(color: const Color(0xFF20262A)),
                  ),
                ),
              ),
            ),
            // Keep the face bright; the dark gradient is concentrated
            // on the left where the typography lives.
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      stops: [0, .34, .57, .76, 1],
                      colors: [
                        Color(0xFF0C0C0C),
                        Color(0xF20C0C0C),
                        Color(0xD90C0C0C),
                        Color(0x380C0C0C),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              bottom: 0,
              width: width * .18,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.transparent,
                        _accent.withValues(alpha: .045),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else ...[
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: heroHeight * .64,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 1.08, end: 1),
                duration: const Duration(milliseconds: 1400),
                curve: Curves.easeOutCubic,
                builder: (context, scale, child) => Transform.scale(
                  scale: scale,
                  child: child,
                ),
                child: Image.asset(
                  _workspace,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  errorBuilder: (_, __, ___) =>
                      Container(color: const Color(0xFF20262A)),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: heroHeight * .72,
              child: const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      stops: [0, .3, 1],
                      colors: [
                        _bg,
                        Color(0x990C0C0C),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
          Positioned(top: 0, left: 0, right: 0, child: _nav(wide, pad)),
          if (wide)
            Positioned(
              left: pad,
              top: 0,
              bottom: 0,
              width: math.min(width * .55, 690.0),
              child: Padding(
                padding: const EdgeInsets.only(top: 145, bottom: 52),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: _accent,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: _accent, blurRadius: 14, spreadRadius: 2),
                          ],
                        ),
                      ),
                      const SizedBox(width: 11),
                      Text(
                        'MOROCCAN BUILDER  /  BASED IN CHINA',
                        style: TextStyle(
                          color: _ink.withValues(alpha: .88),
                          fontSize: 11,
                          letterSpacing: 2.1,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ]),
                    const Spacer(),
                    Text(
                      'CURIOUS BY NATURE.\nBUILDER BY CHOICE.',
                      style: TextStyle(
                        color: _ink.withValues(alpha: .9),
                        fontSize: 16,
                        letterSpacing: 3.2,
                        height: 1.4,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'I’M ZACK.',
                        style: GoogleFonts.kanit(
                          fontSize: 184,
                          height: .84,
                          letterSpacing: -10,
                          fontWeight: FontWeight.w900,
                          color: _ink,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 490),
                      child: Text(
                        'I’m Zakaria Fahsi — a computer science student, software developer and product builder exploring AI, intelligent systems and robotics.',
                        style: TextStyle(
                          color: _ink.withValues(alpha: .84),
                          fontSize: 15,
                          height: 1.8,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Wrap(spacing: 12, runSpacing: 12, children: [
                      _pill('EXPLORE MY WORK  ↘', true, () => _go(_projects)),
                      _pill('GET TO KNOW ME  ↗', false, () => _go(_about)),
                    ]),
                    const Spacer(),
                    Row(children: [
                      Expanded(
                        child: Text(
                          'SOFTWARE  ·  AI  ·  PRODUCT THINKING  ·  ROBOTICS',
                          style: const TextStyle(
                            color: _muted,
                            fontSize: 9,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: _float,
                        builder: (_, __) => Transform.translate(
                          offset: Offset(0, math.sin(_float.value * math.pi) * 6),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'SCROLL TO EXPLORE',
                                style: TextStyle(
                                  color: _accent,
                                  fontSize: 9,
                                  letterSpacing: 1.6,
                                ),
                              ),
                              SizedBox(height: 8),
                              Icon(Icons.south_rounded, color: _accent, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ]),
                  ],
                ),
              ),
            )
          else
            Positioned(
              left: pad,
              right: pad,
              top: heroHeight * .48,
              bottom: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: _accent,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: _accent, blurRadius: 12, spreadRadius: 2),
                        ],
                      ),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      'MOROCCAN BUILDER  /  BASED IN CHINA',
                      style: TextStyle(
                        color: _ink.withValues(alpha: .9),
                        fontSize: 8,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ]),
                  const Spacer(),
                  Text(
                    'CURIOUS BY NATURE.  BUILDER BY CHOICE.',
                    style: TextStyle(
                      color: _ink.withValues(alpha: .9),
                      fontSize: 10,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'I’M ZACK.',
                      style: GoogleFonts.kanit(
                        fontSize: 112,
                        height: .86,
                        letterSpacing: -6,
                        fontWeight: FontWeight.w900,
                        color: _ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Computer science student, software developer and product builder exploring AI and robotics.',
                    style: TextStyle(
                      color: _ink.withValues(alpha: .84),
                      fontSize: 12,
                      height: 1.65,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 17),
                  Wrap(spacing: 9, runSpacing: 9, children: [
                    _pill('EXPLORE MY WORK  ↘', true, () => _go(_projects)),
                    _pill('GET TO KNOW ME  ↗', false, () => _go(_about)),
                  ]),
                  const Spacer(),
                  const Text(
                    'SOFTWARE  /  AI  /  ROBOTICS',
                    style: TextStyle(color: _muted, fontSize: 8, letterSpacing: 1.4),
                  ),
                ],
              ),
            ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(height: 1, color: _ink.withValues(alpha: .3)),
          ),
        ],
      ),
    );
  }

  Widget _nav(bool wide, double pad) => Padding(
    padding: EdgeInsets.fromLTRB(pad, 22, pad, 12),
    child: Row(children: [
      Text('Z.', style: GoogleFonts.kanit(color: _accent, fontSize: 32, height: 1, fontWeight: FontWeight.w900)),
      const SizedBox(width: 10),
      Text('ZAKARIA FAHSI', style: TextStyle(color: _ink, fontSize: 10, letterSpacing: 2.2, fontWeight: FontWeight.w700)),
      const Spacer(),
      if (wide) ...[
        _navItem('ABOUT', _about), _navItem('EXPERTISE', _expertise), _navItem('PROJECTS', _projects), _navItem('GALLERY', _gallery), _navItem('CONTACT', _contact),
      ] else IconButton(onPressed: () => setState(() => _menuOpen = !_menuOpen),
        icon: Icon(_menuOpen ? Icons.close : Icons.menu_rounded, color: _ink)),
    ]),
  );

  Widget _navItem(String label, GlobalKey key) => TextButton(
    onPressed: () => _go(key),
    child: Text(label, style: const TextStyle(color: _ink, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w500)),
  );

  Widget _mobileMenu() => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: const Color(0xF20F1113), border: Border.all(color: _ink.withValues(alpha: .2)), borderRadius: BorderRadius.circular(16)),
    child: Column(children: [
      _mobileItem('ABOUT', _about), _mobileItem('EXPERTISE', _expertise), _mobileItem('PROJECTS', _projects), _mobileItem('GALLERY', _gallery), _mobileItem('CONTACT', _contact),
    ]),
  );

  Widget _mobileItem(String label, GlobalKey key) => Align(alignment: Alignment.centerLeft,
    child: TextButton(onPressed: () => _go(key), child: Text(label, style: const TextStyle(color: _ink, letterSpacing: 2))));

  Widget _marqueeSection() => Container(
    color: _bg, padding: const EdgeInsets.symmetric(vertical: 30),
    child: Column(children: [
      _marqueeLine('IDEAS INTO PRODUCTS  ✳  BUILD WITH PURPOSE  ✳  STAY CURIOUS  ✳  ', reverse: false),
      const SizedBox(height: 8),
      _marqueeLine('CODE  ✳  DESIGN  ✳  EXPERIMENT  ✳  REPEAT  ✳  ', reverse: true),
    ]),
  );

  Widget _marqueeLine(String text, {required bool reverse}) => ClipRect(
    child: AnimatedBuilder(animation: _marquee, builder: (_, __) {
      final shift = (_marquee.value * 420) * (reverse ? -1 : 1);
      return Transform.translate(offset: Offset(shift, 0),
        child: Row(mainAxisSize: MainAxisSize.min, children: List.generate(4, (_) => Padding(
          padding: const EdgeInsets.only(right: 26),
          child: Text(text, style: TextStyle(color: _ink.withValues(alpha: .72), fontSize: 15, letterSpacing: 2.2, fontWeight: FontWeight.w600)),
        ))));
    }),
  );

  Widget _aboutSection(bool wide, double pad) => Container(
    key: _about, padding: EdgeInsets.fromLTRB(pad, 110, pad, 115),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _eyebrow('01  /  THE PERSON BEHIND THE PROJECTS'),
      const SizedBox(height: 28),
      Text('NOT JUST HERE\nTO WRITE CODE.',
        style: GoogleFonts.kanit(fontSize: wide ? 92 : 55, height: .92, letterSpacing: -4, fontWeight: FontWeight.w800, color: _ink)),
      const SizedBox(height: 42),
      if (wide) Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(flex: 9, child: _avatarPanel()),
        const SizedBox(width: 70),
        Expanded(flex: 10, child: _aboutCopy()),
      ]) else Column(children: [_avatarPanel(), const SizedBox(height: 34), _aboutCopy()]),
    ]),
  );

  Widget _avatarPanel() => Container(
    height: 510, clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(color: const Color(0xFF171A1D), borderRadius: BorderRadius.circular(8),
      border: Border.all(color: _ink.withValues(alpha: .18))),
    child: Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _PanelGrid()),
      Positioned(top: 18, left: 18, child: _smallLabel('PROFILE / 001')),
      Positioned.fill(child: Image.asset('assets/images/portfolioimage.png', fit: BoxFit.contain, alignment: Alignment.bottomCenter,
        errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.person_outline, size: 150, color: _accent)))),
      Positioned(left: 18, bottom: 18, child: _smallLabel('ZAKARIA  ·  MOROCCO')),
      Positioned(right: 18, bottom: 18, child: Icon(Icons.north_east, color: _accent.withValues(alpha: .8))),
    ]),
  );

  Widget _aboutCopy() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text('HI, I’M ZAKARIA.', style: GoogleFonts.kanit(fontSize: 32, fontWeight: FontWeight.w700, color: _ink)),
    const SizedBox(height: 18),
    const Text('I’m a Moroccan computer science student at CQUPT in Chongqing, China. My journey with code started when I was 10 years old, beginning with C and a curiosity about how things work.',
      style: TextStyle(color: _ink, fontSize: 16, height: 1.85, fontWeight: FontWeight.w300)),
    const SizedBox(height: 16),
    const Text('Since then, I’ve explored Python and data analysis, discovered cybersecurity, and moved into building real products with Flutter, Dart and Firebase. Now I’m combining that foundation with AI and a growing interest in robotics.',
      style: TextStyle(color: _muted, fontSize: 15, height: 1.9, fontWeight: FontWeight.w300)),
    const SizedBox(height: 25),
    const Wrap(spacing: 9, runSpacing: 9, children: [
      _Tag('MOROCCO 🇲🇦'), _Tag('CHONGQING 🇨🇳'), _Tag('COMPUTER SCIENCE'), _Tag('PRODUCT BUILDER'), _Tag('AI + ROBOTICS'),
    ]),
  ]);

  Widget _expertiseSection(bool wide, double pad) => Container(
    key: _expertise, color: const Color(0xFFF1F2F0),
    padding: EdgeInsets.fromLTRB(pad, 100, pad, 110),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('02  /  WHAT I BRING TO THE TABLE', style: TextStyle(color: _bg.withValues(alpha: .65), fontSize: 10, letterSpacing: 1.8, fontWeight: FontWeight.w700)),
      const SizedBox(height: 24),
      Text('MY TOOLKIT.', style: GoogleFonts.kanit(color: _bg, fontSize: wide ? 112 : 65, height: .9, fontWeight: FontWeight.w900, letterSpacing: -5)),
      const SizedBox(height: 52),
      _skillRow('01', 'SOFTWARE DEVELOPMENT', 'Flutter, Dart and Python — turning ideas into practical applications and polished user experiences.'),
      _skillRow('02', 'BACKEND & CLOUD', 'Firebase, authentication, databases, cloud functions and the systems that make products work.'),
      _skillRow('03', 'AI & PROMPT ENGINEERING', 'Designing effective AI workflows and exploring how intelligent tools can solve real problems.'),
      _skillRow('04', 'DATA & ANALYTICAL THINKING', 'A foundation in Python, data analysis and breaking complex problems into clear steps.'),
      _skillRow('05', 'CYBERSECURITY & SYSTEMS', 'An ongoing interest in security, system design and understanding technology beneath the surface.'),
      _skillRow('06', 'ROBOTICS — THE NEXT FRONTIER', 'Exploring the bridge between software, intelligence and machines that interact with the real world.'),
    ]),
  );

  Widget _skillRow(String number, String title, String description) => Container(
    padding: const EdgeInsets.symmetric(vertical: 25),
    decoration: BoxDecoration(border: Border(top: BorderSide(color: _bg.withValues(alpha: .18)))),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: 62, child: Text(number, style: GoogleFonts.kanit(color: _bg.withValues(alpha: .45), fontSize: 30, fontWeight: FontWeight.w700))),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: GoogleFonts.kanit(color: _bg, fontSize: 22, fontWeight: FontWeight.w700, height: 1.1)),
        const SizedBox(height: 8),
        ConstrainedBox(constraints: const BoxConstraints(maxWidth: 650),
          child: Text(description, style: TextStyle(color: _bg.withValues(alpha: .66), fontSize: 14, height: 1.75, fontWeight: FontWeight.w300))),
      ])),
      const SizedBox(width: 12),
      Icon(Icons.arrow_outward_rounded, color: _bg.withValues(alpha: .5), size: 20),
    ]),
  );

  Widget _projectsSection(bool wide, double pad) => Container(
    key: _projects, padding: EdgeInsets.fromLTRB(pad, 105, pad, 110),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _eyebrow('03  /  SELECTED BUILDS'),
      const SizedBox(height: 22),
      Text('IDEAS, MEET\nEXECUTION.', style: GoogleFonts.kanit(fontSize: wide ? 94 : 57, height: .9, fontWeight: FontWeight.w900, letterSpacing: -4, color: _ink)),
      const SizedBox(height: 18),
      const Text('Real products, real problems, and a lot of learning along the way.',
        style: TextStyle(color: _muted, fontSize: 15, height: 1.7)),
      const SizedBox(height: 40),
      _projectCard('01', 'BRIKOOL', 'A service marketplace connecting customers with local professionals.', 'FLUTTER  /  FIREBASE  /  MARKETPLACE', 'B', const Color(0xFF314D3A), wide, _desk),
      const SizedBox(height: 18),
      _projectCard('02', 'FYCO', 'A fashion e-commerce experience built around product presentation and conversion.', 'ECOMMERCE  /  ANALYTICS  /  FIREBASE', 'F', const Color(0xFF664A43), wide, _office),
      const SizedBox(height: 18),
      _projectCard('03', 'LOCATION ANDALOUS', 'A modern car-rental platform with booking flows and fleet management.', 'FLUTTER  /  FIREBASE  /  AUTOMOTIVE', 'A', const Color(0xFF3C5267), wide, _city),
    ]),
  );

  Widget _projectCard(String n, String name, String description, String stack, String letter, Color tint, bool wide, String image) => _HoverProject(
    number: n, name: name, description: description, stack: stack, letter: letter, tint: tint, wide: wide, image: image,
  );

  Widget _gallerySection(bool wide, double pad) => Container(
    key: _gallery, color: const Color(0xFF121416),
    padding: EdgeInsets.fromLTRB(pad, 100, pad, 110),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _eyebrow('04  /  BEYOND THE SCREEN'),
      const SizedBox(height: 22),
      Text('THE HUMAN\nBEHIND THE BUILD.', style: GoogleFonts.kanit(fontSize: wide ? 82 : 49, height: .92, letterSpacing: -3, fontWeight: FontWeight.w900, color: _ink)),
      const SizedBox(height: 14),
      const Text('A small visual moodboard of the person, places and spaces that shape the journey.',
        style: TextStyle(color: _muted, fontSize: 14, height: 1.7)),
      const SizedBox(height: 34),
      if (wide) Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(flex: 5, child: _galleryImage('THE AVATAR', 'A digital portrait of me', 'assets/images/portfolioimage.png', 440, true)),
        const SizedBox(width: 14),
        Expanded(flex: 4, child: Padding(padding: const EdgeInsets.only(top: 58), child: _galleryImage('THE WORKSPACE', 'Where ideas take shape', _workspace, 310, true))),
        const SizedBox(width: 14),
        Expanded(flex: 4, child: _galleryImage('LATE NIGHT IDEAS', 'Always learning, always building', _desk, 390, false)),
      ]) else Column(children: [
        _galleryImage('THE AVATAR', 'A digital portrait of me', 'assets/images/portfolioimage.png', 410, true),
        const SizedBox(height: 14),
        _galleryImage('THE WORKSPACE', 'Where ideas take shape', _workspace, 280, true),
        const SizedBox(height: 14),
        _galleryImage('LATE NIGHT IDEAS', 'Always learning, always building', _desk, 300, false),
      ]),
    ]),
  );

  Widget _galleryImage(String title, String subtitle, String source, double height, bool asset) => Container(
    height: height, clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: const Color(0xFF24282B), border: Border.all(color: _ink.withValues(alpha: .13))),
    child: Stack(fit: StackFit.expand, children: [
      if (asset) Image.asset(source, fit: BoxFit.cover, alignment: Alignment.topCenter)
      else Image.network(source, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: const Color(0xFF272C30))),
      const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xE6000000)]))),
      Positioned(left: 17, right: 14, bottom: 18, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: _accent, fontSize: 9, letterSpacing: 1.8, fontWeight: FontWeight.w700)),
        const SizedBox(height: 5), Text(subtitle, style: GoogleFonts.kanit(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w500)),
      ])),
    ]),
  );

  Widget _contactSection(bool wide, double pad) => Container(
    key: _contact, padding: EdgeInsets.fromLTRB(pad, 110, pad, 105),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _eyebrow('05  /  THE NEXT CHAPTER'),
      const SizedBox(height: 28),
      Text('LET’S MAKE\nSOMETHING\nMATTER.', style: GoogleFonts.kanit(fontSize: wide ? 110 : 65, height: .84, letterSpacing: -5, fontWeight: FontWeight.w900, color: _ink)),
      const SizedBox(height: 25),
      const Text('I’m always up for ambitious ideas, meaningful collaborations and conversations about technology’s next frontier.',
        style: TextStyle(color: _muted, fontSize: 15, height: 1.8)),
      const SizedBox(height: 27),
      _pill('BACK TO THE TOP  ↑', true, () => _go(_home)),
    ]),
  );

  Widget _eyebrow(String text) => Row(children: [
    Container(width: 25, height: 1, color: _accent), const SizedBox(width: 11),
    Text(text, style: const TextStyle(color: _accent, fontSize: 9, letterSpacing: 1.8, fontWeight: FontWeight.w700)),
  ]);

  Widget _smallLabel(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(color: const Color(0xCC0C0C0C), border: Border.all(color: _ink.withValues(alpha: .2))),
    child: Text(text, style: const TextStyle(color: _ink, fontSize: 8, letterSpacing: 1.4)),
  );

  Widget _pill(String text, bool filled, VoidCallback onTap) => OutlinedButton(
    onPressed: onTap,
    style: OutlinedButton.styleFrom(
      backgroundColor: filled ? _accent : Colors.transparent,
      foregroundColor: filled ? _bg : _ink,
      side: BorderSide(color: filled ? _accent : _ink.withValues(alpha: .55), width: 1),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      shape: const StadiumBorder(),
    ),
    child: Text(text, style: const TextStyle(fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
  );

  Widget _footer(double pad) => Padding(
    padding: EdgeInsets.fromLTRB(pad, 22, pad, 28),
    child: Row(children: [
      Text('Z.  ZAKARIA FAHSI', style: TextStyle(color: _accent, fontSize: 10, letterSpacing: 1.8, fontWeight: FontWeight.w800)),
      const Spacer(),
      const Text('BUILT WITH CURIOSITY  ·  © 2026', style: TextStyle(color: _muted, fontSize: 8, letterSpacing: 1.1)),
    ]),
  );
}

class _Tag extends StatelessWidget {
  final String text;
  const _Tag(this.text);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(border: Border.all(color: _ink.withValues(alpha: .25)), borderRadius: BorderRadius.circular(30)),
    child: Text(text, style: const TextStyle(color: _ink, fontSize: 8, letterSpacing: 1.1)),
  );
}

class _HoverProject extends StatefulWidget {
  final String number, name, description, stack, letter, image;
  final Color tint;
  final bool wide;
  const _HoverProject({required this.number, required this.name, required this.description, required this.stack, required this.letter, required this.tint, required this.wide, required this.image});
  @override
  State<_HoverProject> createState() => _HoverProjectState();
}

class _HoverProjectState extends State<_HoverProject> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, _hover ? -5 : 0, 0),
      padding: EdgeInsets.all(widget.wide ? 27 : 17),
      decoration: BoxDecoration(color: const Color(0xFF151719), borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _hover ? _accent.withValues(alpha: .6) : _ink.withValues(alpha: .13))),
      child: widget.wide ? Row(children: [
        Expanded(flex: 5, child: _copy()),
        const SizedBox(width: 28),
        Expanded(flex: 6, child: _visual()),
      ]) : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _visual(), const SizedBox(height: 22), _copy(),
      ]),
    ),
  );

  Widget _copy() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [
      Text(widget.number, style: const TextStyle(color: _muted, fontSize: 11, letterSpacing: 1.5)),
      const Spacer(), Icon(Icons.arrow_outward_rounded, color: _hover ? _accent : _muted),
    ]),
    const SizedBox(height: 36),
    Text(widget.name, style: GoogleFonts.kanit(color: _ink, fontSize: widget.wide ? 43 : 34, height: 1, fontWeight: FontWeight.w800, letterSpacing: -1)),
    const SizedBox(height: 14),
    Text(widget.description, style: const TextStyle(color: _muted, fontSize: 14, height: 1.7)),
    const SizedBox(height: 25),
    Text(widget.stack, style: const TextStyle(color: _accent, fontSize: 8, letterSpacing: 1.2, fontWeight: FontWeight.w700)),
  ]);

  Widget _visual() => ClipRRect(
    borderRadius: BorderRadius.circular(8),
    child: SizedBox(height: widget.wide ? 285 : 205, width: double.infinity,
      child: Stack(fit: StackFit.expand, children: [
        Image.network(widget.image, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: widget.tint)),
        Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight,
          colors: [widget.tint.withValues(alpha: .75), Colors.transparent]))),
        Center(child: Text(widget.letter, style: GoogleFonts.kanit(color: Colors.white.withValues(alpha: .8), fontSize: 150, height: 1, fontWeight: FontWeight.w900))),
        Positioned(left: 15, bottom: 14, child: Text('SELECTED BUILD  /  2026', style: TextStyle(color: Colors.white.withValues(alpha: .9), fontSize: 8, letterSpacing: 1.4))),
      ]),
    ),
  );
}

class _GrainGrid extends CustomPainter {
  final double scroll;
  _GrainGrid(this.scroll);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = _ink.withValues(alpha: .025)..strokeWidth = .5;
    const step = 74.0;
    final shift = (scroll * .025) % step;
    for (double x = -step + shift; x < size.width + step; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = -step + shift; y < size.height + step; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }
  @override
  bool shouldRepaint(covariant _GrainGrid oldDelegate) => oldDelegate.scroll != scroll;
}

class _PanelGrid extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = _accent.withValues(alpha: .07)..strokeWidth = .5;
    for (double x = 0; x < size.width; x += 35) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += 35) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }
  @override
  bool shouldRepaint(covariant _PanelGrid oldDelegate) => false;
}
