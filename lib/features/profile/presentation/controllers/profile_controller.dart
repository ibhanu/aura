import 'package:aura_mobile/features/profile/domain/models/user_profile.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final Rx<UserProfile> currentUser = UserProfile(
    id: 'u1',
    name: 'Bhanu Pratap',
    age: 28,
    job: 'Software Engineer',
    bio:
        'Passionate about building great products. Love coding, coffee, and traveling.',
    images: [
      'https://i.pravatar.cc/150?u=myprofile',
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&q=80',
    ],
    interests: ['Coding', 'Travel', 'Coffee', 'Music'],
    desires: ['Relationship', 'Networking'],
    stats: {
      'Height': '180 cm',
      'Zodiac': 'Leo',
    },
  ).obs;

  // Available options for pickers
  final List<String> availableInterests = [
    'Coding',
    'Travel',
    'Coffee',
    'Music',
    'Art',
    'Fitness',
    'Photography',
    'Reading',
    'Gaming',
    'Cooking',
    'Dancing',
    'Hiking'
  ];

  final List<String> availableDesires = [
    'Relationship',
    'Casual',
    'Friendship',
    'Networking',
    'Chat',
    'Date'
  ];

  final List<String> zodiacSigns = [
    'Aries',
    'Taurus',
    'Gemini',
    'Cancer',
    'Leo',
    'Virgo',
    'Libra',
    'Scorpio',
    'Sagittarius',
    'Capricorn',
    'Aquarius',
    'Pisces'
  ];

  void updateProfile({
    String? name,
    String? job,
    String? bio,
    int? age,
  }) {
    currentUser.value = currentUser.value.copyWith(
      name: name,
      job: job,
      bio: bio,
      age: age,
    );
    update(); // Notify listeners
  }

  void toggleInterest(String interest) {
    final currentInterests = List<String>.from(currentUser.value.interests);
    if (currentInterests.contains(interest)) {
      currentInterests.remove(interest);
    } else {
      if (currentInterests.length < 5) {
        currentInterests.add(interest);
      } else {
        Get.snackbar('Limit Reached', 'You can only select up to 5 interests');
        return;
      }
    }
    currentUser.value = currentUser.value.copyWith(interests: currentInterests);
    update();
  }

  void toggleDesire(String desire) {
    final currentDesires = List<String>.from(currentUser.value.desires);
    if (currentDesires.contains(desire)) {
      currentDesires.remove(desire);
    } else {
      if (currentDesires.length < 3) {
        currentDesires.add(desire);
      } else {
        Get.snackbar('Limit Reached', 'You can only select up to 3 desires');
        return;
      }
    }
    currentUser.value = currentUser.value.copyWith(desires: currentDesires);
    update();
  }

  void updateStat(String key, String value) {
    final currentStats = Map<String, String>.from(currentUser.value.stats);
    currentStats[key] = value;
    currentUser.value = currentUser.value.copyWith(stats: currentStats);
    update();
  }

  // --- Image Helpers (Mocked) ---

  void addImage() {
    // Mock functionality - random image from Unsplash
    if (currentUser.value.images.length < 6) {
      final newImages = List<String>.from(currentUser.value.images);
      // Just creating a random-ish URL to simulate a new upload
      newImages.add(
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&q=80&sig=${DateTime.now().millisecondsSinceEpoch}');
      currentUser.value = currentUser.value.copyWith(images: newImages);
      update();
    } else {
      Get.snackbar('Full', 'You can specific up to 6 photos');
    }
  }

  void removeImage(int index) {
    if (currentUser.value.images.length > 1) {
      final newImages = List<String>.from(currentUser.value.images);
      newImages.removeAt(index);
      currentUser.value = currentUser.value.copyWith(images: newImages);
      update();
    } else {
      Get.snackbar('Warning', 'You must have at least one photo');
    }
  }

  void reorderImages(int oldIndex, int newIndex) {
    final newImages = List<String>.from(currentUser.value.images);
    final item = newImages.removeAt(oldIndex);
    newImages.insert(newIndex, item);
    currentUser.value = currentUser.value.copyWith(images: newImages);
    update();
  }
}
