import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String designation;
  final String avatarUrl;
  final List<ProfileStat> stats;

  const ProfileCard({
    super.key,
    required this.name,
    required this.designation,
    required this.avatarUrl,
    required this.stats,
});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(16),
      child: Padding(
          padding: const EdgeInsets.all(20),
        child: LayoutBuilder(
            builder: (context, constraints) {
    final bool isTablet = constraints.maxWidth > 600;

    return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    CircleAvatar(
    radius: isTablet ? 60 : 45,
    backgroundColor: theme.colorScheme.surfaceContainerHighest,
    child: ClipOval(
    child: Image.network("",
    width: isTablet ? 120:90,
    height: isTablet ? 120:90,
    fit: BoxFit.cover,

    // LOADER
    loadingBuilder: (context, child, loadingProgress) {
    if (loadingProgress == null) {
    return child;
    }

    return SizedBox(
    width: isTablet ? 120:90,
    height: isTablet ? 120:90,
    child: const Center(
    child: CircularProgressIndicator(),
    ),
    );
    },
    errorBuilder: (context, child, stackTrace) {
    return Icon(
    Icons.person,
    size: isTablet ? 60:45,
    );
    },
    ),
    ),
    ),

    const SizedBox(height: 16),

    Text(
    name,
    style: theme.textTheme.headlineSmall,
    ),

    const SizedBox(height: 6),

    Text(
    designation,
    style: theme.textTheme.bodyMedium,
    ),
    const SizedBox(height: 24),

    Row(
    children: stats.map((stat) {
    return Expanded(
    child: Column(
    children: [
    Text(
    stat.value,
    style: theme.textTheme.titleLarge,
    ),

    const SizedBox(height: 4),

    Text(
    stat.title,
    style: theme.textTheme.bodySmall,
    ),
    ],
    ),
    );
    }).toList(),
    ),
    ],
    );
    },
      ),
    ),
    );
  }
}

class ProfileStat {
  final String title;
  final String value;

  const ProfileStat({
    required this.title,
    required this.value,
});
}