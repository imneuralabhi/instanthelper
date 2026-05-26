class OnboardingPage {
  final String title;
  final String subtitle;
  final String icon;

  const OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class OnboardingPages {
  static const List<OnboardingPage> pages = [
    OnboardingPage(
      title: 'Services at your doorstep',
      subtitle: 'Book trusted professionals for any home service with just a few taps',
      icon: 'home',
    ),
    OnboardingPage(
      title: 'Trusted & verified workers',
      subtitle: 'Every professional is background-checked, trained, and rated by real customers',
      icon: 'shield',
    ),
    OnboardingPage(
      title: 'Book in under 60 seconds',
      subtitle: 'Quick booking, real-time tracking, and cashless payments for a seamless experience',
      icon: 'calendar',
    ),
  ];
}
