import '../models/virtual_trip.dart';

const List<VirtualTrip> kTrips = [
  VirtualTrip(id:'asia_wonders', title:'Wonders of Asia', region:'Asia', emoji:'🏯', durationLabel:'4 stops', accentColorHex:0xFFFF7043, stops:[
    TripStop(countryId:'india', storyLine:'Start in India at the glowing Taj Mahal.', funPrompt:'Can you say "Namaste"?'),
    TripStop(countryId:'china', storyLine:'Walk along the Great Wall of China.', funPrompt:'Pretend to march like a panda explorer!'),
    TripStop(countryId:'japan', storyLine:'See Mount Fuji and cherry blossoms in Japan.', funPrompt:'Make an origami fold with your hands.'),
    TripStop(countryId:'thailand', storyLine:'Finish with a smile in Thailand and meet elephants.', funPrompt:'Give your biggest explorer smile!'),
  ]),
  VirtualTrip(id:'safari_africa', title:'Safari Africa', region:'Africa', emoji:'🦁', durationLabel:'4 stops', accentColorHex:0xFF8D6E63, stops:[
    TripStop(countryId:'egypt', storyLine:'Discover pyramids by the Nile in Egypt.', funPrompt:'Walk like a camel across the sand.'),
    TripStop(countryId:'kenya', storyLine:'Go on safari in Kenya to spot lions and giraffes.', funPrompt:'Can you roar like a lion?'),
    TripStop(countryId:'south_africa', storyLine:'Climb up Table Mountain in South Africa.', funPrompt:'Stretch your arms wide like a mountain.'),
    TripStop(countryId:'madagascar', storyLine:'Meet lemurs in magical Madagascar.', funPrompt:'Hop like a lemur!'),
  ]),
  VirtualTrip(id:'europe_castles', title:'European Castles', region:'Europe', emoji:'🏰', durationLabel:'4 stops', accentColorHex:0xFF5C6BC0, stops:[
    TripStop(countryId:'uk', storyLine:'Hear Big Ben chime in the United Kingdom.', funPrompt:'Say "Hello" like a royal explorer.'),
    TripStop(countryId:'france', storyLine:'Visit the Eiffel Tower in France.', funPrompt:'Pretend to take a photo in Paris.'),
    TripStop(countryId:'germany', storyLine:'Explore a fairytale castle in Germany.', funPrompt:'Imagine your own castle name!'),
    TripStop(countryId:'italy', storyLine:'Travel to ancient Rome in Italy.', funPrompt:'Say "Ciao!" with a big wave.'),
  ]),
  VirtualTrip(id:'americas_adventure', title:'Americas Adventure', region:'Americas', emoji:'🌎', durationLabel:'4 stops', accentColorHex:0xFF2E7D32, stops:[
    TripStop(countryId:'canada', storyLine:'Feel the mist of Niagara Falls in Canada.', funPrompt:'Make a waterfall sound!'),
    TripStop(countryId:'usa', storyLine:'Visit the Statue of Liberty in the USA.', funPrompt:'Strike a brave explorer pose.'),
    TripStop(countryId:'mexico', storyLine:'Explore a Maya pyramid in Mexico.', funPrompt:'Count to five in Spanish: uno to cinco!'),
    TripStop(countryId:'peru', storyLine:'Climb to Machu Picchu in Peru.', funPrompt:'Pretend to climb a mountain.'),
  ]),
  VirtualTrip(id:'oceania_reefs', title:'Oceania & Reefs', region:'Oceania', emoji:'🐠', durationLabel:'3 stops', accentColorHex:0xFF00ACC1, stops:[
    TripStop(countryId:'australia', storyLine:'Snorkel near the Great Barrier Reef in Australia.', funPrompt:'Swim like a fish!'),
    TripStop(countryId:'fiji', storyLine:'Relax on sunny beaches in Fiji.', funPrompt:'Say "Bula!" with a smile.'),
    TripStop(countryId:'new_zealand', storyLine:'Discover mountains and Maori culture in New Zealand.', funPrompt:'Say "Kia ora!" to a friend.'),
  ]),
];
