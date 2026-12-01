import 'package:flutter/material.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/source_entity.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required this.sources,
    required this.selectedIndex,
    required this.onSourceSelected,
  });

  final List<SourceEntity> sources;
  final int selectedIndex;
  final void Function(int index) onSourceSelected;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sources.length,
      initialIndex: selectedIndex,
      child: SizedBox(
        height: 50,
        child: TabBar(
          onTap: onSourceSelected,
          tabs: sources.map((e) => Tab(text: e.name)).toList(),
          isScrollable: true,
          labelStyle: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
          unselectedLabelStyle: Theme.of(context).textTheme.titleSmall,
        ),
      ),
    );
  }
}
