import '../models/announcement.dart';
import '../models/event.dart';
import '../models/prayer_time.dart';
import '../models/masjid_info.dart';

/// Mock data service for providing static data
class MockDataService {
  // Announcements mock data
  static List<Announcement> getAnnouncements() {
    return [
      Announcement(
        id: '1',
        title: 'Ramadan Schedule 2025',
        description: 'Special prayer times and iftar arrangements for the holy month',
        fullContent: '''
Ramadan Mubarak! 

We are pleased to announce the special schedule for the holy month of Ramadan 2025.

Prayer Times:
- Fajr: 5:00 AM
- Dhuhr: 12:30 PM
- Asr: 4:00 PM
- Maghrib: 6:30 PM (Iftar)
- Isha: 8:00 PM
- Taraweeh: 8:30 PM

Iftar arrangements:
- Community iftar will be served daily at 6:30 PM
- Volunteers are welcome to contribute
- Please register for iftar sponsorship

Special Programs:
- Daily Quran recitation after Fajr
- Evening lectures after Taraweeh
- Weekend youth programs

May Allah accept our fasts and prayers. Ramadan Kareem!
        ''',
        date: '2025-12-06',
        imageUrl: 'https://images.unsplash.com/photo-1601741114281-27f6e4b5d4c3?w=800',
        isRead: false,
      ),
      Announcement(
        id: '2',
        title: 'Charity Drive - Help the Community',
        description: 'Annual charity collection for families in need',
        fullContent: '''
Annual Charity Drive

We are organizing our annual charity drive to support families in need within our community.

Donation Items Needed:
- Non-perishable food items
- Clothing (new or gently used)
- School supplies for children
- Financial contributions

Collection Points:
- Main entrance: Daily 9 AM - 9 PM
- Office: Weekdays 10 AM - 5 PM

Drop-off dates: December 10-20, 2025

Your generosity makes a difference. JazakAllah Khair for your support!
        ''',
        date: '2025-12-10',
        imageUrl: 'https://images.unsplash.com/photo-1469571486292-0ba58a3f068b?w=800',
        isRead: false,
      ),
      Announcement(
        id: '3',
        title: 'Eid al-Fitr Celebration',
        description: 'Join us for Eid prayers and community celebration',
        fullContent: '''
Eid Mubarak!

Join us for Eid al-Fitr prayers and celebration.

Eid Prayer Schedule:
- First Prayer: 7:00 AM
- Second Prayer: 8:30 AM
- Third Prayer: 10:00 AM

Celebration Activities:
- Community breakfast after prayers
- Children's activities and games
- Food stalls and bazaar
- Family photo sessions

Location: Main prayer hall and courtyard

Please arrive early for parking. We look forward to celebrating with you!
        ''',
        date: '2025-12-15',
        imageUrl: 'https://images.unsplash.com/photo-1511632765486-a01980e01a18?w=800',
        isRead: true,
      ),
      Announcement(
        id: '4',
        title: 'Weekly Quran Study Circle',
        description: 'Join our weekly Quran study and discussion group',
        fullContent: '''
Weekly Quran Study Circle

Every Saturday evening, we gather for Quran study and discussion.

Schedule:
- Time: 6:00 PM - 7:30 PM
- Day: Every Saturday
- Location: Library Hall

Topics Covered:
- Tafsir (Quranic interpretation)
- Arabic language basics
- Memorization techniques
- Discussion and Q&A

All levels welcome - beginners to advanced students.

For more information, contact the office.
        ''',
        date: '2025-12-08',
        isRead: false,
      ),
      Announcement(
        id: '5',
        title: 'Youth Program Registration Open',
        description: 'Register your children for our educational youth programs',
        fullContent: '''
Youth Program Registration

Registration is now open for our winter youth programs.

Programs Available:
1. Islamic Studies for Kids (Ages 6-12)
   - Sundays 10 AM - 12 PM
   
2. Teen Discussion Group (Ages 13-17)
   - Fridays 5 PM - 6:30 PM
   
3. Arabic Language Classes
   - Saturdays 2 PM - 4 PM

Registration Deadline: December 20, 2025
Program Start: January 5, 2026

Limited spots available. Register early!
        ''',
        date: '2025-12-12',
        isRead: false,
      ),
    ];
  }

  // Events mock data
  static List<Event> getEvents() {
    return [
      Event(
        id: '1',
        name: 'Friday Jummah Prayer',
        description: 'Weekly congregational Friday prayer with khutbah',
        fullDetails: '''
Friday Jummah Prayer

Join us every Friday for the congregational Jummah prayer.

Schedule:
- First Khutbah: 12:30 PM
- First Prayer: 1:00 PM
- Second Khutbah: 1:30 PM
- Second Prayer: 2:00 PM

Special Notes:
- Please arrive 15 minutes early
- Parking available in adjacent lot
- Childcare available during prayer
- Khutbah delivered in English and Arabic

This is a weekly recurring event.
        ''',
        date: '2025-12-13',
        time: '12:30 PM',
        location: 'Main Prayer Hall',
        imageUrl: 'https://images.unsplash.com/photo-1601741114281-27f6e4b5d4c3?w=800',
      ),
      Event(
        id: '2',
        name: 'Community Iftar',
        description: 'Daily community iftar during Ramadan',
        fullDetails: '''
Community Iftar

Join us daily during Ramadan for community iftar.

Time: 6:30 PM (Maghrib time)
Location: Community Hall

Details:
- Free iftar meal for all
- Dates and water provided
- Special arrangements for families
- Volunteers welcome

Sponsorship opportunities available. Contact office for details.
        ''',
        date: '2025-12-14',
        time: '6:30 PM',
        location: 'Community Hall',
        imageUrl: 'https://images.unsplash.com/photo-1469571486292-0ba58a3f068b?w=800',
      ),
      Event(
        id: '3',
        name: 'Islamic Lecture Series',
        description: 'Monthly educational lecture on Islamic topics',
        fullDetails: '''
Islamic Lecture Series

Monthly educational lecture covering various Islamic topics.

This Month's Topic: "The Importance of Community in Islam"
Speaker: Imam Ahmed Hassan
Date: December 20, 2025
Time: 7:00 PM - 8:30 PM
Location: Main Hall

Topics Covered:
- Building strong Muslim communities
- The role of masjid in community life
- Supporting one another in faith

Q&A session after lecture. All welcome!
        ''',
        date: '2025-12-20',
        time: '7:00 PM',
        location: 'Main Hall',
        imageUrl: 'https://images.unsplash.com/photo-1511632765486-a01980e01a18?w=800',
      ),
      Event(
        id: '4',
        name: 'Quran Memorization Competition',
        description: 'Annual Quran memorization competition for all ages',
        fullDetails: '''
Quran Memorization Competition

Annual competition for Quran memorization (Hifz).

Categories:
- Children (Ages 6-12): 1-5 Juz
- Youth (Ages 13-17): 1-10 Juz
- Adults: 1-30 Juz

Registration: December 15-25, 2025
Competition Date: January 10, 2026
Time: 9:00 AM - 2:00 PM

Prizes and certificates for all participants.
Winners will be announced at the annual dinner.

Register at the office or online.
        ''',
        date: '2026-01-10',
        time: '9:00 AM',
        location: 'Main Hall',
        imageUrl: 'https://images.unsplash.com/photo-1601741114281-27f6e4b5d4c3?w=800',
      ),
      Event(
        id: '5',
        name: 'Community Cleanup Day',
        description: 'Volunteer to help clean and maintain the masjid',
        fullDetails: '''
Community Cleanup Day

Join us for a day of community service to clean and maintain our masjid.

Date: December 22, 2025
Time: 9:00 AM - 12:00 PM

Activities:
- Cleaning prayer areas
- Organizing library
- Landscaping and gardening
- General maintenance

All volunteers welcome! Refreshments provided.
Bring your family and friends for this rewarding community activity.
        ''',
        date: '2025-12-22',
        time: '9:00 AM',
        location: 'Masjid Premises',
        imageUrl: 'https://images.unsplash.com/photo-1469571486292-0ba58a3f068b?w=800',
      ),
    ];
  }

  // Prayer times mock data
  static List<PrayerTime> getPrayerTimes() {
    return [
      PrayerTime(
        name: 'Fajr',
        time: '5:30 AM',
        arabicName: 'الفجر',
      ),
      PrayerTime(
        name: 'Dhuhr',
        time: '12:15 PM',
        arabicName: 'الظهر',
      ),
      PrayerTime(
        name: 'Asr',
        time: '3:45 PM',
        arabicName: 'العصر',
      ),
      PrayerTime(
        name: 'Maghrib',
        time: '6:20 PM',
        arabicName: 'المغرب',
      ),
      PrayerTime(
        name: 'Isha',
        time: '7:45 PM',
        arabicName: 'العشاء',
      ),
    ];
  }

  // Masjid info
  static MasjidInfo getMasjidInfo() {
    return MasjidInfo(
      name: 'Al-Noor Masjid',
      address: '123 Islamic Way, City, State 12345',
      phone: '+1 (555) 123-4567',
      email: 'info@alnoor masjid.org',
      website: 'www.alnoormasjid.org',
      googleMapsLink: 'https://maps.google.com/?q=Al-Noor+Masjid',
      socialMedia: {
        'Facebook': 'https://facebook.com/alnoormasjid',
        'Twitter': 'https://twitter.com/alnoormasjid',
        'Instagram': 'https://instagram.com/alnoormasjid',
        'YouTube': 'https://youtube.com/alnoormasjid',
      },
    );
  }
}

