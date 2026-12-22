import '../models/virtual_trip.dart';

const List<VirtualTrip> kTrips = [
  VirtualTrip(id: 'asia_wonders', title: 'Wonders of Asia', region: 'Asia', emoji: '🏯', durationLabel: '6 stops', accentColorHex: 0xFFFF7043, stops: [
    TripStop(countryId: 'india', storyLine: 'Start in India where the Taj Mahal inga thaan iruku!', funPrompt: 'Can you say "Namaste"?'),
    TripStop(countryId: 'japan', storyLine: 'Visit Tokyo in Japan, where Sushi inga thaan poranthuchu!', funPrompt: 'Pretend to make sushi with your hands.'),
    TripStop(countryId: 'china', storyLine: 'See the Great Wall of China romba perusu!', funPrompt: 'March like a panda explorer!'),
    TripStop(countryId: 'south_korea', storyLine: 'Explore Seoul in South Korea, where BTS inga irunthu thaan!', funPrompt: 'Try a fun K-pop dance move.'),
    TripStop(countryId: 'uae', storyLine: 'Look up at the Burj Khalifa, the world tallest building in UAE!', funPrompt: 'Stretch up tall like the Burj Khalifa.'),
    TripStop(countryId: 'thailand', storyLine: 'Meet gentle giants in Thailand, Elephant ku famous!', funPrompt: 'Wave hello to an elephant.'),
  ]),
  VirtualTrip(id: 'africa_safari', title: 'Safari Africa', region: 'Africa', emoji: '🦁', durationLabel: '3 stops', accentColorHex: 0xFF8D6E63, stops: [
    TripStop(countryId: 'egypt', storyLine: 'Discover the Pyramids inga iruku in Egypt!', funPrompt: 'Walk like a camel across the sand.'),
    TripStop(countryId: 'kenya', storyLine: 'Go on Safari ku famous in Kenya!', funPrompt: 'Can you roar like a lion?'),
    TripStop(countryId: 'south_africa', storyLine: 'Spot Lion, Elephant inga iruku in South Africa!', funPrompt: 'Stretch your arms wide like a safari guide.'),
  ]),
  VirtualTrip(id: 'europe_castles', title: 'European Adventures', region: 'Europe', emoji: '🏰', durationLabel: '5 stops', accentColorHex: 0xFF5C6BC0, stops: [
    TripStop(countryId: 'uk', storyLine: 'Hear the Big Ben Clock inga iruku in London!', funPrompt: 'Say "Hello" like a royal explorer.'),
    TripStop(countryId: 'france', storyLine: 'Climb near the Eiffel Tower inga iruku in Paris!', funPrompt: 'Pretend to take a photo in Paris.'),
    TripStop(countryId: 'germany', storyLine: 'Explore Berlin in Germany, Cars ku famous!', funPrompt: 'Zoom around like a race car.'),
    TripStop(countryId: 'italy', storyLine: 'Taste Pizza inga thaan poranthuchu in Rome, Italy!', funPrompt: 'Say "Ciao!" with a big wave.'),
    TripStop(countryId: 'russia', storyLine: 'Visit Moscow in Russia, World la periya country!', funPrompt: 'Spin around like a snowflake.'),
  ]),
  VirtualTrip(id: 'americas_adventure', title: 'Americas Adventure', region: 'Americas', emoji: '🌎', durationLabel: '5 stops', accentColorHex: 0xFF2E7D32, stops: [
    TripStop(countryId: 'canada', storyLine: 'Feel the mist of Niagara Falls inga iruku in Canada!', funPrompt: 'Make a waterfall sound!'),
    TripStop(countryId: 'usa', storyLine: 'Visit the Statue of Liberty inga iruku in the USA!', funPrompt: 'Strike a brave explorer pose.'),
    TripStop(countryId: 'mexico', storyLine: 'Taste Tacos ku famous in Mexico City!', funPrompt: 'Count to five in Spanish: uno to cinco!'),
    TripStop(countryId: 'brazil', storyLine: 'Play football in Brazil, Football ku famous!', funPrompt: 'Pretend to score a goal!'),
    TripStop(countryId: 'argentina', storyLine: 'Cheer in Buenos Aires, Messi inga irunthu thaan!', funPrompt: 'Shout "Goal!" like a football fan.'),
  ]),
  VirtualTrip(id: 'australia_tour', title: 'Kangaroo Country', region: 'Australia', emoji: '🦘', durationLabel: '1 stop', accentColorHex: 0xFF00ACC1, stops: [
    TripStop(countryId: 'australia', storyLine: 'Hop around Canberra in Australia, Kangaroo inga thaan iruku!', funPrompt: 'Hop like a kangaroo!'),
  ]),
];
