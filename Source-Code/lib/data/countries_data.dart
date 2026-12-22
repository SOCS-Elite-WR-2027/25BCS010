import '../models/country.dart';

/// The seven continents used by GeoGlobeKids.
const List<String> kContinents = [
  'Asia',
  'Africa',
  'Europe',
  'North America',
  'South America',
  'Australia',
  'Antarctica',
];

/// The 20 countries used for globe pins, country details, and quizzes.
const List<Country> kCountries = [
  Country(id: 'india', name: 'India', flagEmoji: '🇮🇳', continent: 'Asia', capital: 'New Delhi', language: 'Hindi', funFact: 'Taj Mahal inga thaan iruku!', latitude: 20.6, longitude: 79.0, colorHex: 0xFFFF7043),
  Country(id: 'usa', name: 'USA', flagEmoji: '🇺🇸', continent: 'North America', capital: 'Washington DC', language: 'English', funFact: 'Statue of Liberty inga iruku!', latitude: 39.8, longitude: -98.5, colorHex: 0xFF3F51B5),
  Country(id: 'uk', name: 'UK', flagEmoji: '🇬🇧', continent: 'Europe', capital: 'London', language: 'English', funFact: 'Big Ben Clock inga iruku!', latitude: 55.3, longitude: -3.4, colorHex: 0xFF5C6BC0),
  Country(id: 'japan', name: 'Japan', flagEmoji: '🇯🇵', continent: 'Asia', capital: 'Tokyo', language: 'Japanese', funFact: 'Sushi inga thaan poranthuchu!', latitude: 36.2, longitude: 138.3, colorHex: 0xFFEC407A),
  Country(id: 'china', name: 'China', flagEmoji: '🇨🇳', continent: 'Asia', capital: 'Beijing', language: 'Chinese', funFact: 'Great Wall of China romba perusu!', latitude: 35.9, longitude: 104.2, colorHex: 0xFFE53935),
  Country(id: 'france', name: 'France', flagEmoji: '🇫🇷', continent: 'Europe', capital: 'Paris', language: 'French', funFact: 'Eiffel Tower inga iruku!', latitude: 46.2, longitude: 2.2, colorHex: 0xFF1E88E5),
  Country(id: 'brazil', name: 'Brazil', flagEmoji: '🇧🇷', continent: 'South America', capital: 'Brasilia', language: 'Portuguese', funFact: 'Football ku famous!', latitude: -14.2, longitude: -51.9, colorHex: 0xFF43A047),
  Country(id: 'egypt', name: 'Egypt', flagEmoji: '🇪🇬', continent: 'Africa', capital: 'Cairo', language: 'Arabic', funFact: 'Pyramids inga iruku!', latitude: 26.8, longitude: 30.8, colorHex: 0xFFFFB300),
  Country(id: 'australia', name: 'Australia', flagEmoji: '🇦🇺', continent: 'Australia', capital: 'Canberra', language: 'English', funFact: 'Kangaroo inga thaan iruku!', latitude: -25.3, longitude: 133.8, colorHex: 0xFF00ACC1),
  Country(id: 'canada', name: 'Canada', flagEmoji: '🇨🇦', continent: 'North America', capital: 'Ottawa', language: 'English/French', funFact: 'Niagara Falls inga iruku!', latitude: 56.1, longitude: -106.3, colorHex: 0xFFE53935),
  Country(id: 'germany', name: 'Germany', flagEmoji: '🇩🇪', continent: 'Europe', capital: 'Berlin', language: 'German', funFact: 'Cars ku famous!', latitude: 51.2, longitude: 10.4, colorHex: 0xFFFF8F00),
  Country(id: 'italy', name: 'Italy', flagEmoji: '🇮🇹', continent: 'Europe', capital: 'Rome', language: 'Italian', funFact: 'Pizza inga thaan poranthuchu!', latitude: 41.9, longitude: 12.6, colorHex: 0xFF00897B),
  Country(id: 'russia', name: 'Russia', flagEmoji: '🇷🇺', continent: 'Europe/Asia', capital: 'Moscow', language: 'Russian', funFact: 'World la periya country!', latitude: 61.5, longitude: 105.3, colorHex: 0xFF6A1B9A),
  Country(id: 'south_africa', name: 'South Africa', flagEmoji: '🇿🇦', continent: 'Africa', capital: 'Pretoria', language: '11 Languages', funFact: 'Lion, Elephant inga iruku!', latitude: -30.6, longitude: 22.9, colorHex: 0xFF00796B),
  Country(id: 'mexico', name: 'Mexico', flagEmoji: '🇲🇽', continent: 'North America', capital: 'Mexico City', language: 'Spanish', funFact: 'Tacos ku famous!', latitude: 23.6, longitude: -102.5, colorHex: 0xFF2E7D32),
  Country(id: 'south_korea', name: 'South Korea', flagEmoji: '🇰🇷', continent: 'Asia', capital: 'Seoul', language: 'Korean', funFact: 'BTS inga irunthu thaan!', latitude: 35.9, longitude: 127.8, colorHex: 0xFF3949AB),
  Country(id: 'uae', name: 'UAE', flagEmoji: '🇦🇪', continent: 'Asia', capital: 'Abu Dhabi', language: 'Arabic', funFact: 'Burj Khalifa world tallest building!', latitude: 23.4, longitude: 53.8, colorHex: 0xFF00838F),
  Country(id: 'thailand', name: 'Thailand', flagEmoji: '🇹🇭', continent: 'Asia', capital: 'Bangkok', language: 'Thai', funFact: 'Elephant ku famous!', latitude: 15.9, longitude: 100.9, colorHex: 0xFF7B1FA2),
  Country(id: 'kenya', name: 'Kenya', flagEmoji: '🇰🇪', continent: 'Africa', capital: 'Nairobi', language: 'Swahili', funFact: 'Safari ku famous!', latitude: -0.02, longitude: 37.9, colorHex: 0xFF8D6E63),
  Country(id: 'argentina', name: 'Argentina', flagEmoji: '🇦🇷', continent: 'South America', capital: 'Buenos Aires', language: 'Spanish', funFact: 'Messi inga irunthu thaan!', latitude: -38.4, longitude: -63.6, colorHex: 0xFF039BE5),
];

/// Returns true for exact continent matches and for transcontinental countries
/// such as Russia ('Europe/Asia') under either Europe or Asia.
bool matchesContinent(Country country, String continent) {
  if (continent == 'All') return true;
  return country.continent == continent || country.continent.split('/').contains(continent);
}
