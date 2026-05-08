import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F80ED),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFF101820),
        textTheme: Typography.material2021().black.apply(
          bodyColor: const Color(0xFF1F2933),
          displayColor: const Color(0xFF1F2933),
        ),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF050B16), Color(0xFF12385C), Color(0xFF4EA7D8)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 940),
                child: const ProfileShowcase(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileShowcase extends StatelessWidget {
  const ProfileShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 760;

        return DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFFE9E9E9),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.28),
                blurRadius: 32,
                offset: const Offset(0, 22),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(isWide ? 28 : 16),
            child: isWide
                ? const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: MainProfilePanel()),
                      SizedBox(width: 28),
                      SizedBox(width: 300, child: DetailsPanel()),
                    ],
                  )
                : const Column(
                    children: [
                      MainProfilePanel(),
                      SizedBox(height: 18),
                      DetailsPanel(),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class MainProfilePanel extends StatelessWidget {
  const MainProfilePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [const HeroProfileHeader()],
    );
  }
}

class HeroProfileHeader extends StatelessWidget {
  const HeroProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2F80ED).withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Column(
          children: [
            SizedBox(
              height: 180,
              width: double.infinity,
              child: ClipPath(
                clipper: const HeaderWaveClipper(),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/profile_cropped.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const ColoredBox(
                          color: Color(0xFF2F80ED),
                          child: Icon(
                            Icons.account_circle,
                            color: Colors.white,
                            size: 86,
                          ),
                        );
                      },
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xDD2F80ED),
                            Color(0xB74EA7D8),
                            Color(0x8863D6F2),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -50),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
                child: Column(
                  children: [
                    const ProfileAvatar(size: 104),
                    const SizedBox(height: 14),
                    const StatusBadge(),
                    const SizedBox(height: 10),
                    Text(
                      'Ahmad Luqman Bin Mohamad Amri',
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFF252B36),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Terengganu, Malaysia',
                      style: textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF79808B),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const ProfileQuote(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 0),
          ],
        ),
      ),
    );
  }
}

class HeaderWaveClipper extends CustomClipper<Path> {
  const HeaderWaveClipper();

  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 44)
      ..quadraticBezierTo(
        size.width * 0.34,
        size.height + 16,
        size.width,
        size.height - 30,
      )
      ..lineTo(size.width, 0)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.size, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/profile_cropped.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const ColoredBox(
              color: Color(0xFFE5F4FF),
              child: Icon(
                Icons.account_circle,
                color: Color(0xFF2F80ED),
                size: 50,
              ),
            );
          },
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          'Software Engineering Student',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: const Color(0xFF1E5CA8),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class ProfileQuote extends StatelessWidget {
  const ProfileQuote({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF3FAFF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD8EAF8)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Text(
          '"You can be the prettiest shade of blue but it will never be enough for someone who\'s favorite color is green."',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF2F80ED),
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w500,
            height: 1.45,
          ),
        ),
      ),
    );
  }
}

class DetailsPanel extends StatelessWidget {
  const DetailsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return const InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle('Profile Details'),
          SizedBox(height: 18),
          ProfileDetailsGrid(),
          SizedBox(height: 26),
          Text(
            'Photography Artwork',
            style: TextStyle(
              color: Color(0xFF69717B),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12),
          ArtworkShowcase(),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5EAF0)),
      ),
      child: Padding(padding: const EdgeInsets.all(22), child: child),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: const Color(0xFF252B36),
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class ProfileDetailsGrid extends StatelessWidget {
  const ProfileDetailsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFBFCFE),
          border: Border.all(color: const Color(0xFFE4E9EF)),
        ),
        child: Column(
          children: [
            const Row(
              children: [
                Expanded(
                  child: DetailTile(
                    label: 'Date of birth',
                    value: '11 Ogos 2001',
                  ),
                ),
                GridDivider.vertical(),
                Expanded(
                  child: DetailTile(
                    label: 'Email',
                    value: 'rdluqman@gmail.com',
                  ),
                ),
              ],
            ),
            const GridDivider.horizontal(),
            const Row(
              children: [
                Expanded(
                  child: DetailTile(
                    label: 'Phone number',
                    value: '+60148290848',
                  ),
                ),
                GridDivider.vertical(),
                Expanded(
                  child: DetailTile(label: 'Instagram', value: '@ifimeyy'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DetailTile extends StatelessWidget {
  const DetailTile({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: const Color(0xFF7B8794),
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF1F2933),
                fontWeight: FontWeight.w500,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GridDivider extends StatelessWidget {
  const GridDivider.horizontal({super.key}) : isVertical = false;
  const GridDivider.vertical({super.key}) : isVertical = true;

  final bool isVertical;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isVertical ? 1 : double.infinity,
      height: isVertical ? 96 : 1,
      child: const ColoredBox(color: Color(0xFFE4E9EF)),
    );
  }
}

class ArtworkShowcase extends StatelessWidget {
  const ArtworkShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF5FBFF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD8EAF8)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2F80ED).withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1,
          children: [
            ArtworkPhoto(
              assetPath: 'assets/images/IMG_0786.JPG',
              alignment: Alignment.center,
            ),
            ArtworkPhoto(
              assetPath: 'assets/images/IMG_0787.JPG',
              alignment: Alignment.center,
            ),
            ArtworkPhoto(
              assetPath: 'assets/images/IMG_0887.JPEG',
              alignment: Alignment.center,
            ),
            ArtworkPhoto(
              assetPath: 'assets/images/IMG_1208.JPEG',
              alignment: Alignment.center,
            ),
          ],
        ),
      ),
    );
  }
}

class ArtworkPhoto extends StatelessWidget {
  const ArtworkPhoto({
    required this.assetPath,
    required this.alignment,
    super.key,
  });

  final String assetPath;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(assetPath, fit: BoxFit.cover, alignment: alignment),
    );
  }
}
