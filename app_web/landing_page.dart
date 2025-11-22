child: Column(
  children: [
    const NavBar(),

    HeroSection(key: SectionKeys.heroKey),       // 👈 Inicio
    FeatureSection(),   
    StatsSection(),
    TechnologySection(),

    AboutSection(key: SectionKeys.aboutKey),     // 👈 Nosotros

    TestimonialsSection(),
    DoctorSection(),
    FAQSection(),

    ContactSection(key: SectionKeys.contactKey), // 👈 Contáctanos

    const Footer(),
  ],
),
