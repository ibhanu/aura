import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/home/domain/models/profile_model.dart';
import 'package:aura_mobile/features/home/presentation/controllers/home_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showFilters = true;

  void _onCardScroll(double offset) {
    final shouldShow = offset <= 10;
    if (shouldShow != _showFilters) {
      setState(() => _showFilters = shouldShow);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: _showFilters ? 56 : 0,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: _showFilters ? 1.0 : 0.0,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Stack(
                            children: [
                              _buildFilterBar(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Builder(builder: (context) {
                        if (controller.currentIndex >=
                            controller.profiles.length) {
                          return _buildEmptyState(controller);
                        }

                        // Show the current profile and the next one behind it
                        return Stack(
                          children: [
                            if (controller.currentIndex + 1 <
                                controller.profiles.length)
                              _DiscoveryCard(
                                profile: controller
                                    .profiles[controller.currentIndex + 1],
                                isBackground: true,
                              ),
                            _DiscoveryCard(
                              profile:
                                  controller.profiles[controller.currentIndex],
                              onScroll: _onCardScroll,
                            ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: _buildActionButtons(controller),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(HomeController controller) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.explore_off_outlined,
              size: 80, color: Colors.white24),
          const SizedBox(height: 16),
          const Text(
            "No more frequencies found",
            style: TextStyle(fontSize: 20, color: Colors.white70),
          ),
          const SizedBox(height: 8),
          const Text(
            "Expand your search or check back later",
            style: TextStyle(color: Colors.white38),
          ),
          const SizedBox(height: 32),
          TextButton(
            onPressed: () {
              controller.currentIndex = 0;
              controller.update();
            },
            child: const Text("Reset Stack",
                style: TextStyle(color: AuraTheme.primaryColor)),
          ),
        ],
      ).animate().fade(duration: 800.ms).scale(begin: const Offset(0.9, 0.9)),
    );
  }

  Widget _buildActionButtons(HomeController controller) {
    return Material(
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _circleButton(Icons.close, Colors.white12, Colors.white,
              tag: 'dislike_button', onTap: () => controller.swipeLeft()),
          const SizedBox(width: 24),
          _circleButton(Icons.favorite, AuraTheme.primaryColor, Colors.white,
              tag: 'like_button',
              size: 70,
              onTap: () => controller.swipeRight()),
          const SizedBox(width: 24),
          _circleButton(
              Icons.star,
              Colors.blueAccent.withValues(alpha: 0.2),
              tag: 'superlike_button',
              Colors.blueAccent,
              onTap: () => controller.superLike()),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon, Color bg, Color iconColor,
      {double size = 60, String? tag, required VoidCallback onTap}) {
    final button = GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: bg.withValues(alpha: 0.3),
              blurRadius: 10,
              spreadRadius: 2,
            )
          ],
        ),
        child: Icon(icon, color: iconColor, size: size * 0.5),
      ),
    );

    if (tag != null) {
      return Hero(tag: tag, child: button);
    }
    return button;
  }

  Widget _buildFilterBar() {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _buildFilterChip(
                label: controller.desiresFilterText,
                isActive: controller.filterState.selectedDesires.isNotEmpty,
                onTap: () => _showDesiresFilter(controller),
              ),
              _buildFilterChip(
                label: controller.interestsFilterText,
                isActive: controller.filterState.selectedInterests.isNotEmpty,
                onTap: () => _showInterestsFilter(controller),
              ),
              _buildFilterChip(
                label: controller.distanceFilterText,
                isActive: controller.filterState.maxDistance != null,
                onTap: () => _showDistanceFilter(controller),
              ),
              _buildFilterChip(
                label: controller.cityFilterText,
                isActive: controller.filterState.selectedCity != null,
                onTap: () => _showCityFilter(controller),
              ),
              _buildFilterChip(
                label: controller.ageFilterText,
                isActive: controller.filterState.minAge != null ||
                    controller.filterState.maxAge != null,
                onTap: () => _showAgeFilter(controller),
              ),
              _buildFilterChip(
                label: controller.verifiedFilterText,
                isActive: controller.filterState.verifiedOnly == true,
                onTap: () => _toggleVerifiedFilter(controller),
              ),
              if (controller.hasActiveFilters)
                GestureDetector(
                  onTap: () => controller.clearAllFilters(),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.red.withValues(alpha: 0.4),
                        width: 1,
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.clear, color: Colors.red, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Clear',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? AuraTheme.primaryColor.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive
                ? AuraTheme.primaryColor.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isActive ? AuraTheme.primaryColor : Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down,
              color: isActive ? AuraTheme.primaryColor : Colors.white70,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  void _showUnifiedFilter(HomeController controller,
      {String initialTab = 'Desires'}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AuraTheme.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) => _UnifiedFilterBottomSheet(initialTab: initialTab),
    );
  }

  void _showDesiresFilter(HomeController controller) =>
      _showUnifiedFilter(controller, initialTab: 'Desires');
  void _showCityFilter(HomeController controller) =>
      _showUnifiedFilter(controller, initialTab: 'City');
  void _showDistanceFilter(HomeController controller) =>
      _showUnifiedFilter(controller, initialTab: 'Distance');
  void _showAgeFilter(HomeController controller) =>
      _showUnifiedFilter(controller, initialTab: 'Age');
  void _showInterestsFilter(HomeController controller) =>
      _showUnifiedFilter(controller, initialTab: 'Interests');

  void _toggleVerifiedFilter(HomeController controller) {
    if (controller.filterState.verifiedOnly == true) {
      controller.setVerifiedOnly(null);
    } else {
      controller.setVerifiedOnly(true);
    }
  }
}

class _DiscoveryCard extends StatefulWidget {
  final DiscoveryProfile profile;
  final bool isBackground;
  final void Function(double offset)? onScroll;

  const _DiscoveryCard({
    required this.profile,
    this.isBackground = false,
    this.onScroll,
  });

  @override
  State<_DiscoveryCard> createState() => _DiscoveryCardState();
}

class _DiscoveryCardState extends State<_DiscoveryCard> {
  int _currentImageIndex = 0;
  late PageController _pageController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _scrollController = ScrollController();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    widget.onScroll?.call(_scrollController.offset);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final heroTag = 'profile_${profile.id}';

    return Hero(
      tag: heroTag,
      child: Material(
        color: AuraTheme.cardColor,
        borderRadius: BorderRadius.circular(30),
        clipBehavior: Clip.antiAlias,
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Image Section (Carousel)
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1.0, // Square aspect ratio
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapUp: (details) {
                        final screenWidth = MediaQuery.of(context).size.width;
                        final tapX = details.globalPosition.dx;
                        if (tapX > screenWidth * 0.5) {
                          // Tap on the right side - next image
                          if (_currentImageIndex < profile.images.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        } else {
                          // Tap on the left side - previous image
                          if (_currentImageIndex > 0) {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        }
                      },
                      child: PageView.builder(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        onPageChanged: (index) =>
                            setState(() => _currentImageIndex = index),
                        itemCount: profile.images.length,
                        itemBuilder: (context, index) {
                          return CachedNetworkImage(
                            imageUrl: profile.images[index],
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.5),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Numeric Indicator (1/3 style)
                  Positioned(
                    right: 16,
                    top: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_currentImageIndex + 1}/${profile.images.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Details Section
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Info (moved from image overlay)
                    Row(
                      children: [
                        Text('${profile.name}, ${profile.age}',
                            style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check,
                              color: Colors.white, size: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(profile.job,
                        style: const TextStyle(
                            fontSize: 16, color: Colors.white70)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: AuraTheme.primaryColor, size: 16),
                        const SizedBox(width: 4),
                        Text(profile.distance,
                            style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitle('Bio'),
                    const SizedBox(height: 12),
                    Text(
                      profile.bio,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),
                    _buildSectionTitle('Interests'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: profile.interests
                          .map((interest) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: AuraTheme.primaryColor
                                      .withValues(alpha: 0.1),
                                  border: Border.all(
                                      color: AuraTheme.primaryColor
                                          .withValues(alpha: 0.3)),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  interest,
                                  style: const TextStyle(
                                      color: AuraTheme.primaryColor,
                                      fontWeight: FontWeight.w500),
                                ),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 32),
                    _buildSectionTitle('Stats'),
                    const SizedBox(height: 12),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 2.5,
                      children: profile.stats.entries.map((entry) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.info_outline,
                                  size: 16, color: Colors.white38),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _getStatKey(entry.key),
                                    Text(
                                      entry.value,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                    _buildSectionTitle('Looking For'),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        profile.lookingFor,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(
                        height: 100), // Extra space for floating buttons
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _getStatKey(String key) {
    return Text(
      key,
      style: const TextStyle(
        color: Colors.white38,
        fontSize: 10,
      ),
    );
  }
}

class _UnifiedFilterBottomSheet extends StatefulWidget {
  final String initialTab;

  const _UnifiedFilterBottomSheet({required this.initialTab});

  @override
  State<_UnifiedFilterBottomSheet> createState() =>
      _UnifiedFilterBottomSheetState();
}

class _UnifiedFilterBottomSheetState extends State<_UnifiedFilterBottomSheet> {
  late String _currentTab;
  final List<String> _tabs = [
    'Desires',
    'Interests', // "Fantasy" in map, mapped to Interests data
    'Distance',
    'City', // Using City instead of "Ag..." generic
    'Age',
  ];

  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _tabKeys = {};

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialTab;
    for (var tab in _tabs) {
      _tabKeys[tab] = GlobalKey();
    }

    // Scroll to active tab after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToTab(_currentTab);
    });
  }

  void _scrollToTab(String tab) {
    if (!mounted) return;
    final key = _tabKeys[tab];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        alignment: 0.5, // Center the item
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      decoration: BoxDecoration(
        color: AuraTheme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          // Drag Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Tabs
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: _tabs.map((tab) {
                final isSelected = _currentTab == tab;
                return GestureDetector(
                  key: _tabKeys[tab],
                  onTap: () {
                    setState(() => _currentTab = tab);
                    _scrollToTab(tab);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AuraTheme.primaryColor.withValues(alpha: 0.2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AuraTheme.primaryColor.withValues(alpha: 0.5)
                            : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      tab,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.white54,
                        fontSize: 15,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(color: Colors.white10, height: 1),

          // Content
          Expanded(
            child: GetBuilder<HomeController>(
              builder: (controller) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: KeyedSubtree(
                    key: ValueKey(_currentTab),
                    child: _buildTabContent(controller),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(HomeController controller) {
    switch (_currentTab) {
      case 'Desires':
        return _buildMultiSelectContent(
          title: 'Select your desires to make 2x as many connections.',
          options: controller.availableDesires,
          selectedOptions: controller.filterState.selectedDesires,
          onToggle: controller.toggleDesire,
          onClear: () => controller.clearFilter('desires'),
        );
      case 'Interests':
        return _buildMultiSelectContent(
          title: 'Find people who share your passions.',
          options: controller.availableInterests,
          selectedOptions: controller.filterState.selectedInterests,
          onToggle: controller.toggleInterest,
          onClear: () => controller.clearFilter('interests'),
        );
      case 'City':
        return _buildSingleSelectContent(
          options: controller.availableCities,
          selectedOption: controller.filterState.selectedCity,
          onSelect: controller.setCity,
          onClear: () => controller.clearFilter('city'),
        );
      case 'Distance':
        // Reuse logic from old _DistanceFilterSheet
        return _buildDistanceContent(
          controller.filterState.maxDistance,
          (val) => controller.setMaxDistance(val),
          () => controller.clearFilter('distance'),
        );
      case 'Age':
        // Reuse logic from old _AgeFilterSheet
        return _buildAgeContent(
          controller.filterState.minAge,
          controller.filterState.maxAge,
          (min, max) => controller.setAgeRange(min, max),
          () => controller.clearFilter('age'),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildMultiSelectContent({
    required String title,
    required List<String> options,
    required List<String> selectedOptions,
    required Function(String) onToggle,
    required VoidCallback onClear,
  }) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          title,
          style:
              const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: options.map((option) {
            final isSelected = selectedOptions.contains(option);
            return GestureDetector(
              onTap: () => onToggle(option),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AuraTheme.primaryColor.withValues(alpha: 0.15)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: isSelected
                        ? AuraTheme.primaryColor
                        : Colors.white.withValues(alpha: 0.15),
                    width: isSelected ? 1.5 : 1,
                  ),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontSize: 14,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 100), // Spacing for floating button if needed
      ],
    );
  }

  Widget _buildSingleSelectContent({
    required List<String> options,
    required String? selectedOption,
    required Function(String) onSelect,
    required VoidCallback onClear,
  }) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (selectedOption != null)
              TextButton(
                onPressed: onClear,
                child: const Text('Clear Filter',
                    style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
        ...options.map((option) {
          final isSelected = option == selectedOption;
          return ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              option,
              style: TextStyle(
                color: isSelected ? AuraTheme.primaryColor : Colors.white,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            trailing: isSelected
                ? const Icon(Icons.check, color: AuraTheme.primaryColor)
                : null,
            onTap: () => onSelect(option),
          );
        }),
      ],
    );
  }

  Widget _buildDistanceContent(
    double? currentDistance,
    Function(double?) onChanged,
    VoidCallback onClear,
  ) {
    double distance = currentDistance ?? 10.0;
    return StatefulBuilder(builder: (context, setState) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (currentDistance != null)
                  TextButton(
                    onPressed: onClear,
                    child: const Text('Clear Filter',
                        style: TextStyle(color: Colors.red)),
                  ),
              ],
            ),
            const Spacer(),
            Center(
              child: Text(
                '${distance.toInt()} km',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AuraTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Maximum distance',
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
            ),
            const Spacer(),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AuraTheme.primaryColor,
                inactiveTrackColor: Colors.white12,
                thumbColor: Colors.white,
                trackHeight: 4,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
              ),
              child: Slider(
                value: distance,
                min: 1,
                max: 100,
                divisions: 99,
                onChanged: (value) {
                  setState(() => distance = value);
                  onChanged(value);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('1 km', style: TextStyle(color: Colors.white38)),
                  Text('100 km', style: TextStyle(color: Colors.white38)),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      );
    });
  }

  Widget _buildAgeContent(
    int? minAge,
    int? maxAge,
    Function(int?, int?) onChanged,
    VoidCallback onClear,
  ) {
    var range = RangeValues(
      (minAge ?? 18).toDouble(),
      (maxAge ?? 50).toDouble(),
    );

    return StatefulBuilder(builder: (context, setState) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (minAge != null)
                  TextButton(
                    onPressed: onClear,
                    child: const Text('Clear Filter',
                        style: TextStyle(color: Colors.red)),
                  ),
              ],
            ),
            const Spacer(),
            Center(
              child: Text(
                '${range.start.toInt()} - ${range.end.toInt()}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AuraTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Age range',
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
            ),
            const Spacer(),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AuraTheme.primaryColor,
                inactiveTrackColor: Colors.white12,
                thumbColor: Colors.white,
                trackHeight: 4,
                rangeThumbShape:
                    const RoundRangeSliderThumbShape(enabledThumbRadius: 10),
              ),
              child: RangeSlider(
                values: range,
                min: 18,
                max: 65,
                divisions: 47,
                onChanged: (values) {
                  setState(() => range = values);
                  onChanged(values.start.toInt(), values.end.toInt());
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('18', style: TextStyle(color: Colors.white38)),
                  Text('65', style: TextStyle(color: Colors.white38)),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      );
    });
  }
}
