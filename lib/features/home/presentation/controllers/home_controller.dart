import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../domain/models/profile_model.dart';

// Filter state class to track active filters
class FilterState {
  String? selectedCity;
  double? maxDistance;
  int? minAge;
  int? maxAge;
  bool? verifiedOnly;
  List<String> selectedDesires;
  List<String> selectedInterests;

  FilterState({
    this.selectedCity,
    this.maxDistance,
    this.minAge,
    this.maxAge,
    this.verifiedOnly,
    this.selectedDesires = const [],
    this.selectedInterests = const [],
  });

  FilterState copyWith({
    String? selectedCity,
    double? maxDistance,
    int? minAge,
    int? maxAge,
    bool? verifiedOnly,
    List<String>? selectedDesires,
    List<String>? selectedInterests,
  }) {
    return FilterState(
      selectedCity: selectedCity ?? this.selectedCity,
      maxDistance: maxDistance ?? this.maxDistance,
      minAge: minAge ?? this.minAge,
      maxAge: maxAge ?? this.maxAge,
      verifiedOnly: verifiedOnly ?? this.verifiedOnly,
      selectedDesires: selectedDesires ?? this.selectedDesires,
      selectedInterests: selectedInterests ?? this.selectedInterests,
    );
  }

  void clearCity() => selectedCity = null;
  void clearDistance() => maxDistance = null;
  void clearAge() {
    minAge = null;
    maxAge = null;
  }

  void clearVerified() => verifiedOnly = null;
  void clearDesires() => selectedDesires = [];
  void clearInterests() => selectedInterests = [];

  void clear() {
    selectedCity = null;
    maxDistance = null;
    minAge = null;
    maxAge = null;
    verifiedOnly = null;
    selectedDesires = [];
    selectedInterests = [];
  }
}

class HomeController extends GetxController {
  final List<DiscoveryProfile> _allProfiles = [];
  List<DiscoveryProfile> profiles = [];
  int currentIndex = 0;
  double cardX = 0.0;
  double cardAngle = 0.0;

  // Filter state
  FilterState filterState = FilterState();

  // Available filter options - comprehensive dummy data
  List<String> get availableCities => [
        'Amsterdam',
        'Rotterdam',
        'Utrecht',
        'The Hague',
        'Eindhoven',
        'Groningen',
        'Maastricht',
        'Leiden',
        'Delft',
        'Haarlem',
      ];

  List<String> get availableDesires => [
        'Casual',
        'Long-term',
        'Friendship',
        'Romance',
        'Open Relationship',
        'Marriage',
        'Something Discreet',
        'Networking',
        'Travel Partner',
        'Gym Buddy',
        'Life Partner',
        'Fun & Flirty',
      ];

  List<String> get availableInterests => [
        'Travel',
        'Music',
        'Art',
        'Photography',
        'Fitness',
        'Yoga',
        'Meditation',
        'Cooking',
        'Wine',
        'Coffee',
        'Reading',
        'Movies',
        'Gaming',
        'Hiking',
        'Dancing',
        'Fashion',
        'Design',
        'Tech',
        'Startups',
        'Food',
        'Nature',
        'Pets',
        'Sports',
        'Wellness',
        'Festivals',
      ];

  @override
  void onInit() {
    super.onInit();
    _loadMockProfiles();
    _applyFilters();
  }

  void _loadMockProfiles() {
    _allProfiles.addAll([
      DiscoveryProfile(
        id: '1',
        name: 'Aria',
        age: 24,
        job: 'Design Lead',
        distance: '0.5 miles away',
        distanceKm: 0.8,
        city: 'Amsterdam',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=1000&auto=format&fit=crop',
        images: [
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop',
        ],
        bio:
            'Passionate about minimalist design and urban architecture. I spend my weekends exploring hidden cafes and sketching cityscapes.',
        interests: ['Design', 'Architecture', 'Coffee', 'Sketching', 'Travel'],
        desires: ['Casual', 'Friendship'],
        stats: {
          'Height': '5\'6"',
          'Exercise': 'Often',
          'Drinking': 'Socially',
          'Smoking': 'Never',
          'Star Sign': 'Libra',
        },
        lookingFor:
            'Someone who appreciates the beauty in small details and loves long walks in the city.',
      ),
      DiscoveryProfile(
        id: '2',
        name: 'Julianna',
        age: 26,
        job: 'Artist',
        distance: '1.2 miles away',
        distanceKm: 1.9,
        city: 'Amsterdam',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?q=80&w=1000&auto=format&fit=crop',
        images: [
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1519345182560-3f2917c472ef?q=80&w=1000&auto=format&fit=crop',
        ],
        bio:
            'Exploring the intersection of light and emotion through oil painting. Life is my canvas, and I love adding vibrant colors to it.',
        interests: ['Painting', 'Art', 'Museums', 'Wine', 'Music'],
        desires: ['Long-term', 'Romance'],
        stats: {
          'Height': '5\'4"',
          'Exercise': 'Socially',
          'Drinking': 'Socially',
          'Smoking': 'Never',
          'Star Sign': 'Pisces',
        },
        lookingFor:
            'A creative soul to share galleries and quiet evenings with.',
      ),
      DiscoveryProfile(
        id: '3',
        name: 'Elena',
        age: 23,
        job: 'Yoga Instructor',
        distance: '2.0 miles away',
        distanceKm: 3.2,
        city: 'Rotterdam',
        isVerified: false,
        imageUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop',
        images: [
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?q=80&w=1000&auto=format&fit=crop',
        ],
        bio:
            'Finding balance in every breath. Let\'s flow together. I love nature, meditation, and healthy living.',
        interests: ['Yoga', 'Meditation', 'Nature', 'Hiking', 'Wellness'],
        desires: ['Casual', 'Open Relationship'],
        stats: {
          'Height': '5\'8"',
          'Exercise': 'Daily',
          'Drinking': 'Never',
          'Smoking': 'Never',
          'Star Sign': 'Virgo',
        },
        lookingFor: 'A mindful partner who values health and inner peace.',
      ),
      DiscoveryProfile(
        id: '4',
        name: 'Sophia',
        age: 27,
        job: 'Software Engineer',
        distance: '0.8 miles away',
        distanceKm: 1.3,
        city: 'Amsterdam',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1531746020798-e7953eeadff0?q=80&w=1000&auto=format&fit=crop',
        images: [
          'https://images.unsplash.com/photo-1531746020798-e7953eeadff0?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?q=80&w=1000&auto=format&fit=crop',
        ],
        bio:
            'Building the future, one line of code at a time. I love tech gadgets, gaming, and sci-fi movies.',
        interests: ['Coding', 'Gaming', 'Sci-Fi', 'Gadgets', 'Pizza'],
        desires: ['Long-term', 'Friendship'],
        stats: {
          'Height': '5\'5"',
          'Exercise': 'Socially',
          'Drinking': 'Socially',
          'Smoking': 'Never',
          'Star Sign': 'Aquarius',
        },
        lookingFor:
            'A fellow tech enthusiast for hackathons and late-night gaming sessions.',
      ),
      DiscoveryProfile(
        id: '5',
        name: 'Isabella',
        age: 30,
        job: 'Marketing Manager',
        distance: '5.0 miles away',
        distanceKm: 8.0,
        city: 'Utrecht',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?q=80&w=1000&auto=format&fit=crop',
        images: [
          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?q=80&w=1000&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=1000&auto=format&fit=crop',
        ],
        bio:
            'Lover of good wine, great conversations, and spontaneous adventures.',
        interests: ['Travel', 'Wine', 'Food', 'Networking', 'Reading'],
        desires: ['Romance', 'Long-term'],
        stats: {
          'Height': '5\'7"',
          'Exercise': 'Often',
          'Drinking': 'Socially',
          'Smoking': 'Never',
          'Star Sign': 'Leo',
        },
        lookingFor:
            'Someone who can keep up with my energy and loves to explore.',
      ),
      DiscoveryProfile(
        id: '6',
        name: 'Mia',
        age: 21,
        job: 'Student',
        distance: '3.5 miles away',
        distanceKm: 5.6,
        city: 'Rotterdam',
        isVerified: false,
        imageUrl:
            'https://images.unsplash.com/photo-1502685104226-ee32379fefbe?q=80&w=1000&auto=format&fit=crop',
        images: [
          'https://images.unsplash.com/photo-1502685104226-ee32379fefbe?q=80&w=1000&auto=format&fit=crop',
        ],
        bio:
            'Psychology student by day, party enthusiast by night. Life is too short to be boring!',
        interests: ['Psychology', 'Dancing', 'Music', 'Friends', 'Festivals'],
        desires: ['Casual', 'Friendship'],
        stats: {
          'Height': '5\'3"',
          'Exercise': 'Sometimes',
          'Drinking': 'Often',
          'Smoking': 'Socially',
          'Star Sign': 'Sagittarius',
        },
        lookingFor: 'Someone fun to hang out with and create memories.',
      ),
    ]);
  }

  void _applyFilters() {
    profiles = _allProfiles.where((profile) {
      // City filter
      if (filterState.selectedCity != null &&
          profile.city != filterState.selectedCity) {
        return false;
      }

      // Distance filter
      if (filterState.maxDistance != null &&
          profile.distanceKm > filterState.maxDistance!) {
        return false;
      }

      // Age filter
      if (filterState.minAge != null && profile.age < filterState.minAge!) {
        return false;
      }
      if (filterState.maxAge != null && profile.age > filterState.maxAge!) {
        return false;
      }

      // Verified filter
      if (filterState.verifiedOnly == true && !profile.isVerified) {
        return false;
      }

      // Desires filter
      if (filterState.selectedDesires.isNotEmpty) {
        final hasMatchingDesire =
            filterState.selectedDesires.any((d) => profile.desires.contains(d));
        if (!hasMatchingDesire) return false;
      }

      // Interests filter
      if (filterState.selectedInterests.isNotEmpty) {
        final hasMatchingInterest = filterState.selectedInterests
            .any((i) => profile.interests.contains(i));
        if (!hasMatchingInterest) return false;
      }

      return true;
    }).toList();

    currentIndex = 0;
    update();
  }

  // Filter setters
  void setCity(String? city) {
    filterState.selectedCity = city;
    _applyFilters();
  }

  void setMaxDistance(double? distance) {
    filterState.maxDistance = distance;
    _applyFilters();
  }

  void setAgeRange(int? min, int? max) {
    filterState.minAge = min;
    filterState.maxAge = max;
    _applyFilters();
  }

  void setVerifiedOnly(bool? verified) {
    filterState.verifiedOnly = verified;
    _applyFilters();
  }

  void toggleDesire(String desire) {
    if (filterState.selectedDesires.contains(desire)) {
      filterState.selectedDesires =
          filterState.selectedDesires.where((d) => d != desire).toList();
    } else {
      filterState.selectedDesires = [...filterState.selectedDesires, desire];
    }
    _applyFilters();
  }

  void toggleInterest(String interest) {
    if (filterState.selectedInterests.contains(interest)) {
      filterState.selectedInterests =
          filterState.selectedInterests.where((i) => i != interest).toList();
    } else {
      filterState.selectedInterests = [
        ...filterState.selectedInterests,
        interest
      ];
    }
    _applyFilters();
  }

  void clearAllFilters() {
    filterState.clear();
    _applyFilters();
  }

  void clearFilter(String filterType) {
    switch (filterType) {
      case 'city':
        filterState.clearCity();
        break;
      case 'distance':
        filterState.clearDistance();
        break;
      case 'age':
        filterState.clearAge();
        break;
      case 'verified':
        filterState.clearVerified();
        break;
      case 'desires':
        filterState.clearDesires();
        break;
      case 'interests':
        filterState.clearInterests();
        break;
    }
    _applyFilters();
  }

  // Check if any filter is active
  bool get hasActiveFilters =>
      filterState.selectedCity != null ||
      filterState.maxDistance != null ||
      filterState.minAge != null ||
      filterState.maxAge != null ||
      filterState.verifiedOnly == true ||
      filterState.selectedDesires.isNotEmpty ||
      filterState.selectedInterests.isNotEmpty;

  // Get display text for filters
  String get cityFilterText => filterState.selectedCity ?? 'All Cities';
  String get distanceFilterText => filterState.maxDistance != null
      ? '< ${filterState.maxDistance!.toInt()} km'
      : 'Distance';
  String get ageFilterText {
    if (filterState.minAge != null && filterState.maxAge != null) {
      return 'Age ${filterState.minAge}-${filterState.maxAge}';
    }
    return 'Age';
  }

  String get verifiedFilterText =>
      filterState.verifiedOnly == true ? 'Verified ✓' : 'Verified';
  String get desiresFilterText => filterState.selectedDesires.isNotEmpty
      ? 'Desires (${filterState.selectedDesires.length})'
      : 'Desires';
  String get interestsFilterText => filterState.selectedInterests.isNotEmpty
      ? 'Interests (${filterState.selectedInterests.length})'
      : 'Interests';

  void nextProfile() {
    if (currentIndex < profiles.length) {
      currentIndex++;
      update();
    }
  }

  void swipeLeft() {
    nextProfile();
  }

  void swipeRight() {
    nextProfile();
  }

  void superLike() {
    nextProfile();
  }

  void onHorizontalDragUpdate(DragUpdateDetails details) {
    cardX += details.delta.dx;
    cardAngle = cardX / 500;
    update();
  }

  void onHorizontalDragEnd(DragEndDetails details) {
    if (cardX.abs() > 150) {
      if (cardX > 0) {
        swipeRight();
      } else {
        swipeLeft();
      }
    }
    resetCard();
  }

  void resetCard() {
    cardX = 0.0;
    cardAngle = 0.0;
    update();
  }
}
