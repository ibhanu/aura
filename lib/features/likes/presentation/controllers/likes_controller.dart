import 'package:aura_mobile/features/home/domain/models/profile_model.dart';
import 'package:get/get.dart';

class LikesController extends GetxController {
  final RxBool isPremium = false.obs;
  final RxList<DiscoveryProfile> likes = <DiscoveryProfile>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockLikes();
  }

  void togglePremium() {
    isPremium.value = !isPremium.value;
    update();
  }

  void _loadMockLikes() {
    // Creating some mock profiles for the likes screen
    likes.value = [
      DiscoveryProfile(
        id: '101',
        name: 'Elena',
        age: 23,
        bio:
            'Art enthusiast and coffee lover. Looking for someone to explore galleries with.',
        job: 'Graphic Designer',
        distance: '2 miles away',
        distanceKm: 3.2,
        city: 'New York',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80',
        images: [
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80',
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80',
        ],
        interests: ['Art', 'Coffee', 'Design', 'Travel'],
        desires: ['Relationship', 'Coffee Date'],
        stats: {'Height': '5\'6"', 'Zodiac': 'Leo'},
        lookingFor: 'A serious relationship',
      ),
      DiscoveryProfile(
        id: '102',
        name: 'Sarah',
        age: 25,
        bio: 'Yoga instructor and nature lover. Peace and good vibes only.',
        job: 'Yoga Teacher',
        distance: '5 miles away',
        distanceKm: 8.0,
        city: 'Brooklyn',
        isVerified: false,
        imageUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&q=80',
        images: [
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&q=80',
          'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&q=80',
        ],
        interests: ['Yoga', 'Nature', 'Meditation'],
        desires: ['Friendship', 'Vibes'],
        stats: {'Height': '5\'7"', 'Zodiac': 'Virgo'},
        lookingFor: 'Something casual',
      ),
      DiscoveryProfile(
        id: '103',
        name: 'Jessica',
        age: 22,
        bio: 'Student by day, gamer by night. Let\'s play!',
        job: 'Student',
        distance: '1 mile away',
        distanceKm: 1.6,
        city: 'Manhattan',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&q=80',
        images: [
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&q=80',
        ],
        interests: ['Gaming', 'Anime', 'Sushi'],
        desires: ['Gaming Buddy', 'Late Night Chats'],
        stats: {'Height': '5\'4"', 'Zodiac': 'Gemini'},
        lookingFor: 'Friends first',
      ),
      DiscoveryProfile(
        id: '104',
        name: 'Maya',
        age: 27,
        bio: 'Architect who loves to travel. Always planning the next trip.',
        job: 'Architect',
        distance: '8 miles away',
        distanceKm: 12.8,
        city: 'Queens',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&q=80',
        images: [
          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&q=80',
        ],
        interests: ['Architecture', 'Travel', 'Photography'],
        desires: ['Travel Buddy', 'Relationship'],
        stats: {'Height': '5\'8"', 'Zodiac': 'Libra'},
        lookingFor: 'Long term partner',
      ),
      DiscoveryProfile(
        id: '105',
        name: 'Chloe',
        age: 24,
        bio: 'Music producer. I live for the rhythm.',
        job: 'Producer',
        distance: '3 miles away',
        distanceKm: 4.8,
        city: 'Brooklyn',
        isVerified: false,
        imageUrl:
            'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&q=80',
        images: [
          'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&q=80',
        ],
        interests: ['Music', 'Festivals', 'Vinyl'],
        desires: ['Jam Session', 'Casual'],
        stats: {'Height': '5\'5"', 'Zodiac': 'Aries'},
        lookingFor: 'Creative connection',
      ),
      DiscoveryProfile(
        id: '106',
        name: 'Sophie',
        age: 26,
        bio: 'Chef. I will cook you the best meal of your life.',
        job: 'Chef',
        distance: '4 miles away',
        distanceKm: 6.4,
        city: 'New York',
        isVerified: true,
        imageUrl:
            'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&q=80',
        images: [
          'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&q=80',
        ],
        interests: ['Cooking', 'Wine', 'Foodie'],
        desires: ['Dinner Date', 'Relationship'],
        stats: {'Height': '5\'6"', 'Zodiac': 'Taurus'},
        lookingFor: 'Relationship',
      ),
    ];
  }
}
