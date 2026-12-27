// Franklin's Red Dot Adventures: The Legacy of the Guardians of Los Gatitos
// An interactive story in Ink, adapted from the story of the same name.
//
// HOW THE GAME WORKS
//   * Ten chapters, one medallion each. Every chapter starts at the MAP, which
//     shows the current riddle. The reader solves the riddle by choosing where
//     on the ranch to look. Wrong places cost nothing.
//   * Two helpers live on the map: "Study the old map" (a gentle clue) and
//     "The ranch house" (Erin gives a plain one).
//   * OPTION B: the ranch is walked, not picked from a list. The friends
//     stand in one place (the variable "here") and each choice walks to a
//     neighbouring place. "Search here" starts the chapter when the riddle
//     means that place. The paths are listed in the knot "around".
//   * Each chapter has one moment where Franklin can go wrong. A wrong choice
//     shows a "Whoa there, partner" card that says why, and the reader chooses
//     again. The wrong choice is gone from the list, so nobody gets stuck.
//   * A medallion is either found or not yet found. Finding it earns it in
//     full, however many wrong turns or hints it took (s_curiosity = 1 and
//     so on). Rank follows the medallions found (Seeker, Tenderfoot, Scout,
//     Ranger, Guardian).
//   * Wrong turns and hints are only counted, and the count is shown once,
//     at the very end. Wrong turns are the Whoa cards. Hints are "Study the
//     old map" and the ranch house, counted once per riddle. Looking in a
//     wrong place costs nothing. The last riddle needs the map, so no hint
//     is counted there.
//
// TAGS (read by web/main.js)
//   # CLEAR                    start a fresh page
//   # IMAGE: images/name.jpg   show an illustration
//   # CLASS: name              style a line (title, riddle, badge, whoa, letter...)
//   # GRID                     show this page's choices as a compact grid
//   # ENDING: good             marks the last page
//
// The page also reads these variables to draw the row of medallions:
//   found, rank_name, whoas, hints, and the ten s_ variables below.

VAR chapter = 1          // which medallion the friends are looking for (1 to 10)
VAR found = 0            // how many medallions have been found

VAR here = "barn"        // where the friends are: barn (the prologue), yard, oak, pond,
                         // mountain, cave, bunkhouse, bridge, cemetery, windmill, bell
                         // or point. The page shows it as a heading on every page.
VAR whoas = 0            // wrong turns in the whole story (Whoa cards shown)
VAR hints = 0            // riddles on which a hint was used
VAR ch_whoas = 0         // wrong turns in this chapter
VAR ch_hinted = 0        // 1 if a hint was used on this chapter's riddle

VAR s_curiosity = 0      // 1 once that medallion has been found and earned
VAR s_patience = 0
VAR s_perseverance = 0
VAR s_courage = 0
VAR s_honesty = 0
VAR s_compassion = 0
VAR s_respect = 0
VAR s_responsibility = 0
VAR s_teamwork = 0
VAR s_loyalty = 0

VAR rank_name = "Seeker" // kept up to date for the page to show
VAR wrong_trips = 0      // wrong places visited in this chapter
VAR flips = 0            // rocks flipped in a hurry at the pond
VAR alone_tries = 0      // times Franklin tried to move the timber alone
VAR point_known = 0      // 1 once Friendship Point has been found on the map

-> title

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

=== function stars() ===
~ return s_curiosity + s_patience + s_perseverance + s_courage + s_honesty + s_compassion + s_respect + s_responsibility + s_teamwork + s_loyalty

=== function star(n) ===
{ n:
- 1: ~ return s_curiosity
- 2: ~ return s_patience
- 3: ~ return s_perseverance
- 4: ~ return s_courage
- 5: ~ return s_honesty
- 6: ~ return s_compassion
- 7: ~ return s_respect
- 8: ~ return s_responsibility
- 9: ~ return s_teamwork
- 10: ~ return s_loyalty
}
~ return 0

=== function value_name(n) ===
{ n:
- 1: ~ return "curiosity"
- 2: ~ return "patience"
- 3: ~ return "perseverance"
- 4: ~ return "courage"
- 5: ~ return "honesty"
- 6: ~ return "compassion"
- 7: ~ return "respect"
- 8: ~ return "responsibility"
- 9: ~ return "teamwork"
- 10: ~ return "loyalty"
}
~ return ""

=== function set_star(n) ===
{ n:
- 1: ~ s_curiosity = 1
- 2: ~ s_patience = 1
- 3: ~ s_perseverance = 1
- 4: ~ s_courage = 1
- 5: ~ s_honesty = 1
- 6: ~ s_compassion = 1
- 7: ~ s_respect = 1
- 8: ~ s_responsibility = 1
- 9: ~ s_teamwork = 1
- 10: ~ s_loyalty = 1
}

// Rank follows the medallions found.
=== function rank() ===
{
- found >= 10: ~ return "Guardian"
- found >= 7: ~ return "Ranger"
- found >= 4: ~ return "Scout"
- found >= 1: ~ return "Tenderfoot"
}
~ return "Seeker"

// A wrong turn. Shows the card, then the story goes back to the same choice.
// Use it as:   * [the wrong choice] -> whoa("why to think again") -> label
=== whoa(why) ===
~ whoas += 1
~ ch_whoas += 1
Whoa there, partner! # CLASS: whoa-title
{why} # CLASS: whoa
->->

// Called (as a tunnel) each time a medallion is found.
=== award ===
~ found = chapter
~ set_star(chapter)
Franklin has earned the Medallion of {value_name(chapter)}! # CLASS: badge
{ rank() != rank_name:
    Franklin, Ellie, Simon and Bandit are promoted to {rank()}! # CLASS: promo
}
~ rank_name = rank()
Medallions earned: {found} of 10. # CLASS: tally
~ chapter += 1
~ wrong_trips = 0
~ ch_whoas = 0
~ ch_hinted = 0
->->

// Printed after a visit to a place the riddle does not mean.
// ---------------------------------------------------------------------------
// The riddles
// ---------------------------------------------------------------------------

=== riddle ===
{ chapter:
- 1:
    I have no feet, yet firmly stand, # CLASS: riddle
    My roots reach deep beneath the land. # CLASS: riddle
    I've watched the wagons come and go, # CLASS: riddle
    And hold a secret few may know. # CLASS: riddle
- 2:
    Where water meets the grassy shore, # CLASS: riddle
    And frogs sing songs forevermore, # CLASS: riddle
    Do not hurry, do not race, # CLASS: riddle
    For patience helps you find this place. # CLASS: riddle
    Beneath a stone, both flat and gray, # CLASS: riddle
    The second treasure sleeps away. # CLASS: riddle
- 3:
    Where the trail grows steep and long, # CLASS: riddle
    And weary legs must carry on, # CLASS: riddle
    Where stones were laid with patient hands, # CLASS: riddle
    An ancient wall still proudly stands. # CLASS: riddle
    Climb to where the land meets sky, # CLASS: riddle gap
    And find the wall that stands nearby. # CLASS: riddle
    Behind a stone that rests alone, # CLASS: riddle
    The next Guardian's treasure shall be shown. # CLASS: riddle
- 4:
    Where the creek winds through the land, # CLASS: riddle
    And towering walls of limestone stand, # CLASS: riddle
    Beyond the trees and shadows deep, # CLASS: riddle
    A hidden treasure lies asleep. # CLASS: riddle
    You need not be without a fright, # CLASS: riddle gap
    To choose to do the thing that's right. # CLASS: riddle
    Within the shelter carved by time, # CLASS: riddle
    The fourth medallion you shall find. # CLASS: riddle
- 5:
    Where ranch hands rested long ago, # CLASS: riddle
    And dusty windows barely glow, # CLASS: riddle
    An empty house of weathered wood, # CLASS: riddle
    Still stands where generations stood. # CLASS: riddle
    Within its walls upon a nail, # CLASS: riddle gap
    Hangs something that tells no false tale. # CLASS: riddle
    It speaks no words, yet cannot lie, # CLASS: riddle
    And shows the truth to every eye. # CLASS: riddle
    It sees you as you truly are, # CLASS: riddle gap
    Without a badge or Ranger star. # CLASS: riddle
    Look behind what shows your face, # CLASS: riddle
    To find the treasure's hiding place. # CLASS: riddle
- 6:
    Where flowing waters pass below, # CLASS: riddle
    And wooden boards show years of woe, # CLASS: riddle
    Where travelers cross from side to side, # CLASS: riddle
    The sixth of treasures waits to hide. # CLASS: riddle
    But treasures are not always gold, # CLASS: riddle gap
    And kindness cannot be bought or sold. # CLASS: riddle
    Should someone need a helping hand, # CLASS: riddle
    Your search must wait where you now stand. # CLASS: riddle
    Beneath the path where footsteps fall, # CLASS: riddle gap
    You'll find a treasure, though rather small. # CLASS: riddle
    For those who hear another's plea, # CLASS: riddle
    Will learn what Guardians ought to be. # CLASS: riddle
- 7:
    Where those who came before us sleep, # CLASS: riddle
    And ancient oaks their vigil keep, # CLASS: riddle
    Where names are carved upon the stone, # CLASS: riddle
    And memories live though years have flown. # CLASS: riddle
    Walk softly through this sacred ground, # CLASS: riddle gap
    Let kindness guide each step and sound. # CLASS: riddle
    Though those who rest here cannot speak, # CLASS: riddle
    Their stories hold the truth you seek. # CLASS: riddle
    Find the stone that bears no name, # CLASS: riddle gap
    But wears a star of crimson flame. # CLASS: riddle
    Within its base, concealed from view, # CLASS: riddle
    The seventh treasure waits for you. # CLASS: riddle
- 8:
    Where iron arms reach toward the sky, # CLASS: riddle
    And turn as winds go passing by, # CLASS: riddle
    Where thirsty cattle once would meet, # CLASS: riddle
    And water flowed beneath their feet. # CLASS: riddle
    Through summer heat and winter cold, # CLASS: riddle gap
    It served the ranch in days of old. # CLASS: riddle
    It never asked for praise or pay, # CLASS: riddle
    But did its duty every day. # CLASS: riddle
    Where iron meets the weathered stone, # CLASS: riddle gap
    A crimson star stands all alone. # CLASS: riddle
    Beneath its mark, concealed from sight, # CLASS: riddle
    Awaits the prize for doing right. # CLASS: riddle
- 9:
    My voice once carried across the land, # CLASS: riddle
    Calling together every ranch hand. # CLASS: riddle
    Though I have neither breath nor tongue, # CLASS: riddle
    Across the fields my song once rung. # CLASS: riddle
    From distant pastures they would come, # CLASS: riddle gap
    Many working together as one. # CLASS: riddle
    For no single hand, however strong, # CLASS: riddle
    Could do the work of all day long. # CLASS: riddle
    Where once my voice rang loud and clear, # CLASS: riddle gap
    The ninth of treasures waits quite near. # CLASS: riddle
    Beneath my feet, a secret lies, # CLASS: riddle
    But working together reveals the prize. # CLASS: riddle
- 10:
    Where friends once gathered long ago, # CLASS: riddle
    To watch the evening sunset glow, # CLASS: riddle
    Above the fields where cattle roam, # CLASS: riddle
    They pledged to guard their cherished home. # CLASS: riddle
    Through troubled times and skies of gray, # CLASS: riddle gap
    They stood together, come what may. # CLASS: riddle
    Though years have passed since vows were made, # CLASS: riddle
    Their faithful promise shall not fade. # CLASS: riddle
    Where weary travelers rest awhile, # CLASS: riddle gap
    And memories bring a gentle smile, # CLASS: riddle
    Beneath a seat of weathered stone, # CLASS: riddle
    Awaits a treasure not meant for one alone. # CLASS: riddle
    Nine treasures found, one left to claim, # CLASS: riddle gap
    But riches are not the Guardian's aim. # CLASS: riddle
    For neither gold nor fortune's call, # CLASS: riddle
    Should make you leave a friend to fall. # CLASS: riddle
    Remain true to those who stand with you, # CLASS: riddle gap
    And find the treasure of the faithful and true. # CLASS: riddle
}
->->

// ---------------------------------------------------------------------------
// Prologue: The Forgotten Chest
// ---------------------------------------------------------------------------

=== title ===
# CLEAR
# IMAGE: images/chest.jpg
The Legacy of the Guardians of Los Gatitos # CLASS: title
A Franklin's Red Dot Adventures story. # CLASS: subtitle
Ten medallions are hidden on Los Gatitos Ranch. Solve the riddles to find them all, and help Franklin become a Guardian of Los Gatitos.
+ [Start the story] -> chest

=== chest ===
# CLEAR
# IMAGE: images/chest.jpg
Prologue: The Forgotten Chest # CLASS: chapter
While searching for a new mystery to solve, Franklin discovers an old wooden chest hidden beneath the floorboards of the barn.
Inside the chest are an aged map, a leather-bound journal, a brass compass and a mysterious medallion bearing a single red star.
Franklin carefully unfolds the map. It is a map of Los Gatitos Ranch, although he has to look closely to recognize it. The ranch house and barn are there, but the familiar oak tree near the house is little more than a sapling, and much of what is now pasture is still covered with trees.
- (opts)
* [Look at the brass compass]
    The compass is heavy and cool in his paws. Its needle swings, trembles and settles on north, just as it did for whoever carried it long ago.
    -> opts
* [Look at the medallion with the red star]
    The medallion is bronze, worn smooth at the edges. The red star in its center is the same star Franklin wears on his own Ranger hat. He wonders who wore it first.
    -> opts
+ [Open the leather-bound journal] -> journal

=== journal ===
# CLEAR
# IMAGE: images/map.jpg
Franklin carefully opens the leather-bound journal. The pages have yellowed with age, and the handwriting has faded. The last entry is dated July 6, 1879, and is signed by Captain William Forest Brocket, Erin's great-great-grandfather.
Captain Brocket was a former Texas Ranger who was rumored to have belonged to a mysterious organization known as the Guardians of Los Gatitos.
The Guardians were a group of humans and animals who dedicated themselves to protecting the ranch, helping others and encouraging those around them to do the right thing.
+ [Keep reading] -> ten_values

=== ten_values ===
# CLEAR
# IMAGE: images/map.jpg
As Franklin continues reading, he discovers that the Guardians hid ten medallions throughout Los Gatitos Ranch. Each medallion represents an important value that every Guardian is expected to possess.
Curiosity. Patience. Perseverance. Courage. Honesty. Compassion. Respect. Responsibility. Teamwork. Loyalty. # CLASS: values
Those seeking the medallions must do more than simply find them. They must learn and demonstrate the values each medallion represents, advancing through the ranks of the Guardians along the way.
Franklin's eyes widen with excitement. Could this be the beginning of his greatest adventure yet?
+ [Turn to the last page of the journal] -> first_riddle

// ---------------------------------------------------------------------------
// Chapter 1 begins: the first riddle, and the friends
// ---------------------------------------------------------------------------

=== first_riddle ===
# CLEAR
# IMAGE: images/map.jpg
Chapter 1: The Medallion of Curiosity # CLASS: chapter
On the last page of the journal, Franklin discovers a handwritten riddle.
-> riddle ->
Franklin scratches his head. "What does that mean?"
"Let's look at the map and go through the riddle one line at a time," suggests his sister Ellie.
+ [Hurry out of the barn] -> meet_friends

=== meet_friends ===
# CLEAR
# IMAGE: images/map.jpg
Franklin and Ellie hurry out of the barn with the map and the journal.
Erin waves from the porch of the ranch house. "Franklin! Don't forget to check the water troughs in the southern pasture today."
"I promise!" Franklin calls back.
In the yard they meet Simon the field mouse and Bandit the grackle. "Where are you two going in such a hurry?" asks Simon.
"We're going on a treasure hunt!" Franklin announces. Naturally, Simon and Bandit want to join the adventure.
Franklin takes the brass compass out of his vest. The needle swings, trembles and settles on north.
+ [Set out across the ranch] -> yard

// ---------------------------------------------------------------------------
// Walking the ranch (Option B)
//
//                 cave ------- cemetery ---- mountain
//                  |              |             |
//                  |             oak            |
//                  |              |             |
//   (point) --- bridge - bunkhouse - bell - yard ------ pond
//                    \                       |
//                     '------------------ windmill
//
// Friendship Point can be reached only in chapter 10, once it has been found
// on the map or Erin has spoken of it.
// ---------------------------------------------------------------------------

// The place each riddle means.
=== function target() ===
{ chapter:
- 1: ~ return "oak"
- 2: ~ return "pond"
- 3: ~ return "mountain"
- 4: ~ return "cave"
- 5: ~ return "bunkhouse"
- 6: ~ return "bridge"
- 7: ~ return "cemetery"
- 8: ~ return "windmill"
- 9: ~ return "bell"
}
~ return "point"

// A new riddle has been read. The friends are still where they found the last one.
=== new_riddle ===
# CLEAR
# IMAGE: images/map.jpg
The riddle of the {chapter == 10:last|next} medallion # CLASS: heading
-> riddle ->
"Which way now?" asks Simon. Franklin takes out the brass compass.
+ [Set out] -> arrive

// Shows the place the friends are standing in.
=== arrive ===
{ here:
- "oak": -> oak
- "pond": -> pond
- "mountain": -> mountain
- "cave": -> cave
- "bunkhouse": -> bunkhouse
- "bridge": -> bridge
- "cemetery": -> cemetery
- "windmill": -> windmill
- "bell": -> bell
}
-> yard

// What the friends can do wherever they are standing.
=== around ===
+ [Search here for the medallion] -> search_here
+ {here == "yard"} [Ask Erin, on the porch] -> erin
+ {here == "yard"} [North: The old oak by the road] -> oak
+ {here == "yard"} [East: The fishing pond] -> pond
+ {here == "yard"} [South: The old windmill] -> windmill
+ {here == "yard"} [West: The ruins beside the barn] -> bell
+ {here == "oak"} [North: The old cemetery] -> cemetery
+ {here == "oak"} [South: The ranch house] -> yard
+ {here == "pond"} [North: Cross Mountain] -> mountain
+ {here == "pond"} [West: The ranch house] -> yard
+ {here == "mountain"} [South: The fishing pond] -> pond
+ {here == "mountain"} [West: The old cemetery] -> cemetery
+ {here == "cemetery"} [East: Cross Mountain] -> mountain
+ {here == "cemetery"} [South: The old oak by the road] -> oak
+ {here == "cemetery"} [West: Whispering Shadows Cave] -> cave
+ {here == "cave"} [East: The old cemetery] -> cemetery
+ {here == "cave"} [South: The Willow Creek bridge] -> bridge
+ {here == "bridge"} [North: Whispering Shadows Cave] -> cave
+ {here == "bridge"} [East: The old bunkhouse] -> bunkhouse
+ {here == "bridge"} [Southeast: The old windmill] -> windmill
+ {here == "bridge" and point_known and chapter == 10} [West: Friendship Point] -> point
+ {here == "bunkhouse"} [East: The ruins beside the barn] -> bell
+ {here == "bunkhouse"} [West: The Willow Creek bridge] -> bridge
+ {here == "bell"} [East: The ranch house] -> yard
+ {here == "bell"} [West: The old bunkhouse] -> bunkhouse
+ {here == "windmill"} [North: The ranch house] -> yard
+ {here == "windmill"} [Northwest: The Willow Creek bridge] -> bridge
+ [Study the old map] -> study

// Searching the place the friends are standing in.
=== search_here ===
{ target() == here:
    { chapter:
    - 1: -> ch1
    - 2: -> ch2
    - 3: -> ch3
    - 4: -> ch4
    - 5: -> ch5
    - 6: -> ch6
    - 7: -> ch7
    - 8: -> ch8
    - 9: -> ch9
    }
}
~ wrong_trips += 1
The friends search high and low. {~The riddle must mean somewhere else.|This is not the place the riddle describes.|There is no hidden treasure here today.} # CLASS: note
{wrong_trips >= 2: Ellie taps the old map with her paw. "We keep guessing. Let's study the map, or ask Erin at the ranch house."}
-> around

// A gentle clue: what the old map shows.
=== study ===
# CLEAR
# IMAGE: images/map.jpg
Franklin spreads the old map on the ground and the friends put their heads together.
{ chapter != 10 and ch_hinted == 0:
    ~ hints += 1
    ~ ch_hinted = 1
}
{ chapter:
- 1:
    "One line at a time," says Ellie. "What stands without feet and has roots that reach deep into the ground?"
    "A tree!" says Franklin. "But which one? This map is more than a hundred years old. The ranch looked much different back then."
    He studies the map a little longer. A road is drawn across it, and wagons used to travel along that road long before there were automobiles.
- 2:
    Franklin traces the blue shapes on the map with one claw. The riddle wants water with a grassy shore.
    "The creek has rocky banks," says Ellie. "And the frogs sing loudest somewhere else."
- 3:
    At the edge of the ranch, the brown lines on the map crowd close together. That means high, steep ground.
    "A trail that grows steep and long," Franklin reads. "And a wall where the land meets the sky."
- 4:
    The creek wiggles across the map like a blue ribbon. In one place the mapmaker drew tall cliffs on both sides of it, and a small dark arch.
    "A shelter carved by time," says Ellie. "Not carved by people. By water, and by years."
- 5:
    Behind the barn, the map shows a small square that is not the barn and not the ranch house. Faded letters beside it say BUNK.
    "Where ranch hands rested long ago," Franklin reads.
- 6:
    On the western side of the ranch, the trail and Willow Creek meet. Two short lines cross the blue.
    "Wooden boards, with water passing below," says Ellie. "Something travelers cross."
- 7:
    Beyond the north pasture, the mapmaker drew a fence, and inside it a few tiny crosses beneath the round shapes of oak trees.
    "Where those who came before us sleep," Franklin reads quietly.
- 8:
    In the southern pasture, the map shows a tall tower with a spiky wheel on top, and a water trough beside it.
    "Iron arms that turn in the wind," says Ellie.
    Franklin's ear twitches. The southern pasture. Wasn't there something he was supposed to do there today?
- 9:
    "How can something have a voice without having a tongue?" asks Simon. "And how can it sing without taking a breath?" adds Ellie.
    "I think the important clue is what it was used for," says Franklin. "What would the ranchers have used to call all the ranch hands together?"
    Beside the barn, the map shows a thin little tower that Franklin has never seen standing.
- 10:
    "Where would someone go to watch the sunset over Los Gatitos Ranch?" Ellie asks. "There are a lot of places where you can watch the sunset," Simon replies.
    Then Ellie notices something near the western boundary of the ranch: a small drawing of what appears to be a bench. Beside it, written in faded ink, are the words Friendship Point.
    "I don't remember ever hearing of Friendship Point," Franklin says.
    A thin dotted line leads up to it from the far side of the Willow Creek bridge.
    ~ point_known = 1
}
+ [Fold the map] -> arrive

// A plain clue: Erin knows the ranch.
=== erin ===
# CLEAR
# IMAGE: images/map.jpg
Erin is on the porch of the ranch house. Franklin reads her the riddle.
{ chapter != 10 and ch_hinted == 0:
    ~ hints += 1
    ~ ch_hinted = 1
}
{ chapter:
- 1:
    "Roots and no feet? That's a tree," says Erin. "And if it watched the wagons come and go, it must be the old oak by the road. That tree is more than two hundred years old."
- 2:
    "Frogs singing by a grassy shore? That's the fishing pond," says Erin. "Take your time down there. That pond never did reward anybody for hurrying."
- 3:
    "A stone wall where the land meets the sky," says Erin. "That's the top of Cross Mountain. It's a steep trail, so take plenty of water."
- 4:
    "Limestone walls along the creek," says Erin. "That's Whispering Shadows Cave. It's shallow and it's safe, whatever the stories say. Take your lantern and stay together."
- 5:
    "Where the ranch hands rested? That would be the old bunkhouse behind the barn," says Erin. "Check that the floor is sound before you go in."
- 6:
    "Wooden boards with water passing below," says Erin. "That's the old bridge over Willow Creek, on the western side of the ranch."
- 7:
    Erin's voice grows soft. "That's the old cemetery, on the other side of the north pasture. Walk gently there."
- 8:
    "Iron arms that turn in the wind? That's the old windmill in the southern pasture," says Erin. "And Franklin, while you're out there, remember what you promised me this morning."
- 9:
    "What about the old bell tower that once stood beside the barn?" says Erin. "My great-grandfather used that bell to communicate with the ranch hands working out in the fields. There's not much left of it now but ruins."
- 10:
    Erin looks at the old map and a smile crosses her face. "Friendship Point. I remember that place. There's an old stone bench on a hillside overlooking the ranch. I haven't been up there in years."
    She points to a passage in the journal. Captain Brocket and his closest friends once made a promise at that very spot. No matter what difficulties they faced, they would always stand beside one another and protect the ranch they called home.
    It was there that their friendship became the foundation of the Guardians of Los Gatitos.
    "The old trail starts on the far side of the Willow Creek bridge," says Erin.
    ~ point_known = 1
}
+ [Thank Erin] -> arrive

// ---------------------------------------------------------------------------
// The places. Each one says what the friends see when they walk in. The text
// changes once the medallion hidden there has been found.
// ---------------------------------------------------------------------------

=== yard ===
~ here = "yard"
# CLEAR
# IMAGE: images/map.jpg
The ranch house and the big red barn stand side by side in the middle of Los Gatitos Ranch. {Chickens scratch in the yard, and Erin's rocking chair creaks on the porch.|Erin looks up from the porch and waves.|The yard is quiet in the sun.}
The road runs north, past the old oak. A path leads east to the fishing pond, and another goes south to the pasture. To the west, a heap of old timbers lies beside the barn.
-> around

=== oak ===
~ here = "oak"
# CLEAR
# IMAGE: images/oak.jpg
{ found < 1:
    The old oak stands by the road, north of the ranch house. It is enormous. Erin says it is more than two hundred years old.
- else:
    The old oak stands by the road, just as it has for more than two hundred years. Simon pats the trunk on his way past, the way you might greet an old friend.
}
The road goes on north across the pasture, toward a wrought-iron fence. The ranch house is back to the south.
-> around

=== pond ===
~ here = "pond"
# CLEAR
# IMAGE: images/map.jpg
{ found < 2:
    The fishing pond lies still in the sun. Frogs plop into the water as the kittens come near, and a turtle watches them from a log. It is a fine place to sit and wait for a fish.
- else:
    The frogs are singing at the fishing pond. Franklin sits beside the water for a moment, and does not hurry.
}
A trail climbs north toward Cross Mountain. The ranch house is back to the west.
-> around

=== mountain ===
~ here = "mountain"
# CLEAR
# IMAGE: images/map.jpg
{ found < 3:
    Cross Mountain rises at the edge of the ranch. The trail up its side is steep and long, and the top is lost in the glare of the sky.
- else:
    Cross Mountain rises at the edge of the ranch. Franklin looks all the way up to the top and feels a little taller. Nobody suggests climbing it twice in one day.
}
From the foot of the mountain, one path runs south to the fishing pond and another west to the old cemetery.
-> around

=== cave ===
~ here = "cave"
# CLEAR
# IMAGE: images/map.jpg
{ found < 4:
    The creek winds between tall limestone walls to the dark mouth of Whispering Shadows Cave. Strange whispers drift out of it. Every animal on the ranch knows the stories about that cave.
- else:
    The wind is whispering through Whispering Shadows Cave again. This time it sounds almost friendly.
}
The creek runs south from here to the old bridge. A path leads east to the cemetery.
-> around

=== bunkhouse ===
~ here = "bunkhouse"
# CLEAR
# IMAGE: images/map.jpg
{ found < 5:
    Behind the barn stands the old bunkhouse, where the ranch hands once slept. Its wooden siding is weathered and its windows are thick with dust. Franklin presses his nose to the glass. He can make out a row of old cots, a rusty stove, and something on the back wall that catches the light.
- else:
    The old bunkhouse dozes in the sun behind the barn. Through the dusty window, Franklin can just see the mirror back in its place on the wall.
}
A winding trail leads west to Willow Creek. The side of the barn, and the old timbers lying there, are back to the east.
-> around

=== bridge ===
~ here = "bridge"
# CLEAR
# IMAGE: images/map.jpg
{ found < 6:
    The old wooden bridge crosses Willow Creek on the western side of the ranch. Its gray boards creak under their paws. Below, the water slides past the roots of an old willow tree.
- else:
    Willow Creek slides quietly under the old wooden bridge. Franklin looks down at the willow roots and hopes a certain young rabbit is resting his leg.
}
Upstream, to the north, the creek disappears between limestone walls. Downstream it bends southeast toward the southern pasture. The trail to the bunkhouse is back to the east.
{ point_known and chapter == 10: On the far side of the bridge, an overgrown trail climbs west into the hills. }
-> around

=== cemetery ===
~ here = "cemetery"
# CLEAR
# IMAGE: images/map.jpg
{ found < 7:
    On the other side of the north pasture, a wrought-iron fence surrounds the old cemetery. Weathered headstones rest beneath the branches of several large oak trees. The friends lower their voices without being told.
- else:
    The little flags stand straight in the old cemetery. Franklin takes off his hat as he passes the gate.
}
The road runs south to the old oak. One path leads east toward Cross Mountain and another west toward the creek.
-> around

=== windmill ===
~ here = "windmill"
# CLEAR
# IMAGE: images/map.jpg
{ found < 8:
    The old windmill stands in a distant pasture on the southern end of the ranch. It hasn't been used in many years, and its rusty blades creak as they turn. Franklin has the feeling there is something about this pasture he is supposed to remember.
- else:
    The old windmill creaks in the breeze. The cattle are gathered around a full water trough, and one of them gives Franklin a slow, contented blink.
}
The ranch house is back to the north. A cattle track follows the creek northwest to the old bridge.
-> around

=== bell ===
~ here = "bell"
# CLEAR
# IMAGE: images/map.jpg
{ found < 9:
    Beside the barn lies a heap of fallen timbers, tangled with brush and tall grass. Half hidden among them is a heavy iron bell, resting on its side. "I always wondered what that old bell was used for," says Franklin.
- else:
    The old iron bell rests among the timbers beside the barn. Ellie taps it with one claw, and it gives a small, proud ring.
}
The ranch house is just to the east. Behind the barn, to the west, stands the old bunkhouse.
-> around

=== point ===
~ here = "point"
-> ch10

// ---------------------------------------------------------------------------
// Chapter 1: The Medallion of Curiosity
// ---------------------------------------------------------------------------

=== ch1 ===
# CLEAR
# IMAGE: images/oak.jpg
The old oak by the road is enormous. Erin says it is more than two hundred years old, and wagons used to travel along this road long before there were automobiles.
Franklin circles the great roots. He finds acorns, a beetle and a great deal of moss, but no treasure.
- (opts)
* [Dig under the roots. The riddle says they reach deep.]
    Franklin digs until his paws are brown. He finds a worm, who is not pleased, and nothing else.
    "The riddle says the tree holds the secret," says Ellie. "It doesn't say the dirt does."
    -> opts
+ [Look up. Search every branch and knot of the tree.]
    Franklin steps back and looks up, one branch at a time. Then he notices something unusual.
    "Look! There's a hole in the trunk just above that big branch."
    -> hole
* [There is nothing here. It must be a different tree.] -> whoa("A Ranger does not give up on a clue after one look. Franklin has searched the ground, but he has not looked everywhere yet. Where has he not looked?") -> opts

= hole
Bandit flies up to investigate. "I can see something inside, but the opening is too small for me to get a good look."
"Let me try," says Simon. "I'm small enough to fit through."
+ [Let Simon try] -> box

= box
Simon climbs the tree and carefully squeezes through the opening. A few moments later, he emerges carrying a small, weathered metal box.
Inside is a bronze medallion bearing a red star and the word CURIOSITY.
There is also a small piece of parchment containing another riddle.
Franklin smiles. Asking questions and looking beyond the obvious have led them to their first discovery.
-> award ->
Their adventure has only just begun.
+ [Read the parchment] -> ch2_intro

// ---------------------------------------------------------------------------
// Chapter 2: The Medallion of Patience
// ---------------------------------------------------------------------------

=== ch2_intro ===
# CLEAR
# IMAGE: images/map.jpg
Chapter 2: The Medallion of Patience # CLASS: chapter
Franklin carefully unfolds the parchment and reads the next riddle aloud.
+ [Listen to the riddle] -> new_riddle

=== ch2 ===
# CLEAR
# IMAGE: images/map.jpg
The four friends make their way to the fishing pond. Frogs are singing all along the grassy shore.
Franklin immediately begins looking beneath rocks near their favorite fishing spot. "Where would someone hide a treasure around here?" Ellie wonders.
After several unsuccessful attempts, Franklin begins to grow impatient. "There are hundreds of rocks around this pond. We could be here all day!"
- (opts)
+ {flips < 2} [Flip more rocks. Faster!]
    ~ flips += 1
    { flips == 1:
        Franklin flips rocks with both front paws. Under one is a snail. Under the next is a smaller snail. A frog hops out of his way and gives him a look.
        -> opts
    }
    -> whoa("The riddle says: do not hurry, do not race. Flipping rocks faster will only cover Franklin in mud. What would a patient Ranger do?") -> opts
+ [Stop. Sit still and look carefully around the whole pond.]
    "Remember what the riddle says," says Ellie. "Do not hurry, do not race."
    Franklin takes a slow breath. Instead of continuing to search randomly, the friends stop and carefully examine their surroundings.
    -> look

= look
Across the pond, they notice an outcropping of limestone near the grassy shoreline.
They make their way around the pond to investigate.
"Look!" Franklin exclaims. "There are some loose, flat stones near the top."
+ [Carefully move the stones] -> stones

= stones
# CLEAR
# IMAGE: images/pond.jpg
Carefully moving the stones, they discover a small hollow concealed beneath them. Inside rests another weathered metal box.
Franklin opens it to reveal the Medallion of PATIENCE.
"I guess rushing around wasn't helping us much," Franklin admits.
"Sometimes slowing down helps us get where we're going a little faster," Ellie replies.
-> award ->
Etched into the lid of the box is another riddle.
+ [Read the lid of the box] -> ch3_intro

// ---------------------------------------------------------------------------
// Chapter 3: The Medallion of Perseverance
// ---------------------------------------------------------------------------

=== ch3_intro ===
# CLEAR
# IMAGE: images/pond.jpg
Chapter 3: The Medallion of Perseverance # CLASS: chapter
Franklin brushes the dirt from the lid of the box. The letters are small and deep.
+ [Read the riddle] -> new_riddle

=== ch3 ===
# CLEAR
# IMAGE: images/map.jpg
"It's a difficult hike," Bandit warns. "The trail is steep, but once you reach the top, you can see for miles."
"A Ranger is always ready for a good hike," Franklin declares. "Let's go!"
The friends gather their supplies and begin their climb. At first, Franklin leads the way enthusiastically. Before long, however, the steep trail begins to take its toll.
- (trail)
+ [Stop to catch their breath and drink some water] -> rest
+ [No time to rest. Race for the top!] -> race
* [This is too hard. Turn back.] -> whoa("The climb has only just begun. Being tired is not a reason to quit. It is a reason to rest. What would help the friends keep going?") -> trail

= race
Franklin charges up the trail. For about a minute he is very fast. Then his legs turn to noodles and he has to lie down in the middle of the path.
By the time the others catch up, he has learned something about mountains. Nobody gets up one in a single dash.
+ [Rest, drink some water, and go on at a steady pace] -> rest

= rest
# CLEAR
# IMAGE: images/map.jpg
They stop several times to catch their breath and drink some water.
"Are we almost there?" Simon asks.
"Not quite," Bandit replies from overhead.
Franklin looks up the trail. There is still a considerable distance to climb. His paws ache, and the top seems no closer than before.
- (higher)
+ [Encourage one another and go on, one section of the trail at a time] -> summit
* [Give up. It is only a medallion.] -> whoa("They have come too far to turn around now. Perseverance means going on even when you are tired and discouraged. How can the friends help each other reach the top?") -> higher

= summit
# CLEAR
# IMAGE: images/summit.jpg
Rather than giving up, the friends encourage one another and continue, taking one section of the trail at a time.
Finally, they reach the summit.
The view is spectacular. Below them stretches the beautiful Texas Hill Country and the familiar landscape of Los Gatitos Ranch.
+ [Rest, then look for the old stone wall] -> wall

= wall
# CLEAR
# IMAGE: images/wall.jpg
After resting, Franklin discovers the old stone wall. A large, flat stone rests nearby.
"Behind a stone that rests alone," Franklin reads again.
- (opts)
* [Look under the large, flat stone]
    Franklin heaves up one edge of the flat stone. A lizard blinks at him from underneath and then goes back to sleep. There is no box.
    "The riddle says behind a stone," says Simon. "Not under one."
    -> opts
+ [Look more closely at the stones in the wall]
    Looking more closely, he notices a loose stone in the wall, set a little apart from the others. He carefully removes it, revealing another metal box hidden behind it.
    Inside is the Medallion of PERSEVERANCE.
    -> got

= got
Franklin looks back toward the trail they have just climbed.
The journey has been difficult, but reaching the summit makes every step worthwhile. He realizes that perseverance does not mean never becoming tired or discouraged. It means continuing toward your goal despite the difficulties you encounter.
-> award ->
Inside the box is another riddle.
+ [Read the riddle] -> ch4_intro

// ---------------------------------------------------------------------------
// Chapter 4: The Medallion of Courage
// ---------------------------------------------------------------------------

=== ch4_intro ===
# CLEAR
# IMAGE: images/wall.jpg
Chapter 4: The Medallion of Courage # CLASS: chapter
High on Cross Mountain, with the whole ranch spread out below, Franklin unfolds the next riddle.
+ [Read the riddle] -> new_riddle

=== ch4 ===
# CLEAR
# IMAGE: images/map.jpg
"But that place is haunted!" Simon protests. "Every animal on the ranch knows the stories about that cave."
The friends follow the creek through a secluded part of the ranch until they reach the entrance to the limestone cave.
From inside come strange sounds resembling whispers and moans. Simon takes a step backward. "Did you hear that?"
- (opts)
+ [Stand still and listen carefully. What is really making that sound?]
    Franklin's heart is thumping, but he stays where he is and listens.
    "Rangers must learn to recognize the difference between imagined fears and actual dangers," he says. "We shouldn't let our fears stop us from doing something worthwhile."
    -> wind
* [Charge straight in, to show there is nothing to be scared of]
    Franklin dashes into the dark without his lantern and runs nose-first into a wall of cold limestone.
    Ellie pulls him back out by the tail. "Being brave is not the same as being careless," she says. "You didn't even look where you were going."
    -> opts
* [Run!] -> whoa("Hold on. Franklin does not even know what he would be running from. A Ranger finds out whether a danger is real before he bolts. What should he do first?") -> opts

= wind
Franklin listens carefully at the entrance.
"It's the wind moving through the openings in the limestone. That's how the cave got its name."
After checking that the entrance is safe, Franklin turns on his lantern and cautiously steps inside.
+ [Go in together] -> inside

= inside
# CLEAR
# IMAGE: images/cave.jpg
The lantern casts strange shadows across the limestone walls. As Franklin moves, the shadows seem to move with him.
"It's just our shadows," he reassures Simon.
The friends remain together as they explore the shallow cave. Near the back, Franklin notices a small hollow in the limestone. Inside rests another metal box.
They open it to discover the Medallion of COURAGE.
"I was still a little scared," Simon admits.
"So was I," Franklin replies. "Being courageous doesn't mean you're never afraid. It means making the right decision even when you are afraid."
-> award ->
Also inside the box is another parchment scroll.
+ [Unroll the scroll] -> ch5_intro

// ---------------------------------------------------------------------------
// Chapter 5: The Medallion of Honesty
// ---------------------------------------------------------------------------

=== ch5_intro ===
# CLEAR
# IMAGE: images/cave.jpg
Chapter 5: The Medallion of Honesty # CLASS: chapter
By the light of the lantern, Franklin unrolls the scroll.
+ [Read the riddle] -> new_riddle

=== ch5 ===
# CLEAR
# IMAGE: images/map.jpg
The abandoned bunkhouse has seen better days. Its wooden siding is weathered, several windows are broken, and dust covers nearly everything inside.
After making sure it is safe to enter, the friends step through the door. Things are still hanging on nails all along the walls.
"The treasure is hidden behind something hanging on a nail," Ellie says. "Something that shows us as we really are," adds Franklin. "And something that shows our faces," says Simon.
- (opts)
* [Look behind the rusty horseshoe]
    Franklin lifts the horseshoe off its nail. Behind it is a horseshoe-shaped patch of clean wall. A horseshoe may be lucky, but it does not show anybody their face.
    -> opts
* [Look behind the faded calendar]
    The calendar still shows a month from long, long ago. It tells the date, and the wrong date at that. There is nothing behind it but a spider, who waves.
    -> opts
+ [Look at the old mirror on the back wall]
    "A mirror!" Bandit exclaims. "It speaks no words, yet cannot lie."
    -> mirror

= mirror
The mirror is cloudy with dust. Franklin wipes it with his paw and pauses to look at his reflection.
What does Franklin see?
- (see)
+ [A young kitten who still has much to learn]
    The mirror doesn't show him as the famous Texas Ranger he dreams of becoming. It simply shows Franklin, a young kitten who still has much to learn.
    Franklin looks for a long moment. Then he straightens his hat. That is a fine place to start from.
    -> behind
* [The bravest, cleverest Texas Ranger in the whole Hill Country] -> whoa("A mirror cannot lie, and a Ranger should not lie to himself. Look again, Franklin. Your hat is on backward and there is a cobweb on your ear. What does the mirror really show?") -> see

= behind
+ [Lift the mirror away from the wall] -> got

= got
# CLEAR
# IMAGE: images/bunkhouse.jpg
Carefully lifting the mirror away from the wall, they discover a small hollow containing another metal box.
Inside is the Medallion of HONESTY.
Franklin looks at his reflection once more.
He realizes that honesty means more than telling the truth to others. It also means being truthful with yourself, recognizing your mistakes and accepting who you really are.
-> award ->
Beneath the medallion is another riddle.
+ [Read the riddle] -> ch6_intro

// ---------------------------------------------------------------------------
// Chapter 6: The Medallion of Compassion
// ---------------------------------------------------------------------------

=== ch6_intro ===
# CLEAR
# IMAGE: images/bunkhouse.jpg
Chapter 6: The Medallion of Compassion # CLASS: chapter
Franklin lifts the medallion out of the box. A folded paper is tucked beneath it.
+ [Read the riddle] -> new_riddle

=== ch6 ===
# CLEAR
# IMAGE: images/map.jpg
Bandit flies overhead while Franklin and his friends follow the winding trail. Franklin is excited. They have already discovered five of the ten medallions, and he is eager to find the sixth.
As they approach the bridge, Franklin hears a faint cry coming from the creek bank.
Among the exposed roots of an old willow tree is a young rabbit. The rabbit has injured his leg and cannot climb back up the embankment.
Franklin looks toward the bridge. He is certain the next medallion is hidden somewhere beneath its wooden boards. "We're almost there!" Bandit calls from above.
- (cry)
+ [Go to the rabbit. The medallion can wait.] -> first
* [Get the medallion first. It will only take a minute.] -> whoa("Somebody small is hurt and frightened right now. The riddle said it plainly: should someone need a helping hand, your search must wait. What comes first?") -> cry

= first
Franklin looks back at the frightened rabbit.
"The medallion has been waiting for more than a hundred years," Franklin tells Bandit. "I think it can wait a little longer."
-> help

= help
- (opts)
* [Try to carry the rabbit up the bank]
    Franklin tries to lift the rabbit, who cries out and pulls away. His leg hurts too much to be moved.
    "We could make it worse," says Ellie. "He needs someone who knows how to help."
    -> opts
+ [Send Bandit to fetch Erin, and stay with the rabbit]
    Franklin asks Bandit to fly back to the ranch house and get Erin.
    While waiting, Franklin stays with the rabbit, talking to him and reassuring him that help is on the way.
    ++ [Wait for Erin] -> rescue

= rescue
# CLEAR
# IMAGE: images/rabbit.jpg
When Erin arrives, she carefully rescues the rabbit and prepares to take him back to the ranch house to care for his injured leg.
Before leaving, Erin smiles at Franklin. "Sometimes the most important thing we discover on an adventure isn't what we were looking for."
+ [Return to the bridge] -> search

= search
With the rabbit safely in Erin's care, the friends return to the bridge.
As Franklin examines the old wooden structure, he notices a small red star carved into the side of one of the supporting timbers.
Just beneath it is a loose wooden board. Behind the board, resting inside a small hollow, is another weathered metal box.
+ [Open the box] -> got

= got
# CLEAR
# IMAGE: images/rabbit.jpg
Inside is a beautiful bronze medallion bearing a red star surrounded by two helping hands. Across the top is a single word: COMPASSION.
Franklin turns the medallion over and reads the inscription.
"The greatest treasure is not what we find for ourselves, but what we give of ourselves to others." # CLASS: letter
Franklin smiles as he realizes that he discovered the meaning of the sixth medallion before he even found the box.
-> award ->
Also inside is another parchment scroll.
+ [Unroll the scroll] -> ch7_intro

// ---------------------------------------------------------------------------
// Chapter 7: The Medallion of Respect
// ---------------------------------------------------------------------------

=== ch7_intro ===
# CLEAR
# IMAGE: images/rabbit.jpg
Chapter 7: The Medallion of Respect # CLASS: chapter
Franklin unrolls the parchment and reads the next riddle aloud.
+ [Listen to the riddle] -> new_riddle

=== ch7 ===
# CLEAR
# IMAGE: images/map.jpg
The cemetery dates back to the earliest days of Los Gatitos Ranch. Surrounded by an old wrought-iron fence, it contains weathered headstones beneath the spreading branches of several large oak trees.
An elderly man is standing beside one of the headstones, holding a small American flag. He greets the four friends and explains that many of the people buried there helped build Los Gatitos Ranch.
Some were ranch hands, while others were farmers, teachers and soldiers. "Every one of them had a story," he explains. "And every one of them deserves to be remembered."
+ [Walk softly through the cemetery] -> notice
+ [Race between the headstones to find the stone with the star] -> race

= race
Franklin bounds off between the headstones, and leaves fly up behind him.
The elderly man clears his throat, quite gently. Franklin stops with one paw in the air. He remembers the riddle. Walk softly through this sacred ground.
"Sorry," says Franklin, and he means it.
+ [Walk softly through the cemetery] -> notice

= notice
As they walk through the cemetery, Ellie notices that several small American flags have fallen over. Simon discovers that leaves and fallen branches have covered some of the older headstones.
Near the entrance, Franklin can see an old stone monument that might be worth a closer look.
- (care)
+ [Put the treasure hunt on hold and tidy the cemetery] -> tidy
* [Find the medallion first. The leaves are not going anywhere.] -> whoa("Look around, partner. Flags have fallen and leaves cover the names of people who built this ranch. Respect is something you show by what you do. What needs doing here?") -> care

= tidy
# CLEAR
# IMAGE: images/cemetery.jpg
Without being asked, Franklin and his friends put their treasure hunt on hold.
They straighten the flags, gather the fallen branches and carefully clear away the leaves without disturbing the graves.
The elderly man smiles as he watches them work. "Respect isn't just something you talk about," he tells them. "It's something you demonstrate through your actions."
+ [Now look for the stone that bears no name] -> stones

= stones
Which stone does the riddle mean?
- (opts)
* [The tall headstone of J. T. Brocket]
    The stone reads J. T. Brocket, Ranch Hand, Founder. A fine stone, and a name that Franklin knows. But the riddle asks for a stone that bears no name.
    -> opts
* [The small stone with a lamb carved on top]
    The letters are nearly worn away, but there is a name here, and two dates very close together. Ellie brushes a leaf from the little lamb. This is not the stone, but nobody minds having stopped.
    -> opts
+ [The old monument near the cemetery entrance]
    -> monument

= monument
# CLEAR
# IMAGE: images/cemetery.jpg
Unlike the headstones, the monument bears no name. Instead, carved into its surface is a single, faded red star. It was placed there long ago to honor everyone who helped establish Los Gatitos Ranch.
Franklin examines its base and discovers a small wooden panel fitted into a recess in the stone. Carefully opening it, he discovers another weathered metal box.
Inside is the seventh medallion. Its bronze surface bears a red star surrounded by a circle of figures standing together. Across the top is a single word: RESPECT.
"The worth of another is not measured by their position, possessions or power, but by the dignity that belongs to everyone." # CLASS: letter
+ [Look around the cemetery] -> got

= got
# CLEAR
# IMAGE: images/cemetery.jpg
Franklin looks around the cemetery. Although he never met the people buried there, their lives helped shape the world he enjoys today.
He also realizes that respect is something that should be shown to the living as well as to those who came before them.
Before leaving, Franklin removes his hat and quietly thanks those who helped make Los Gatitos Ranch what it is today.
-> award ->
As they reach the cemetery gate, Ellie speaks up. "What does the next riddle say?"
+ [Read the riddle] -> ch8_intro

// ---------------------------------------------------------------------------
// Chapter 8: The Medallion of Responsibility
// ---------------------------------------------------------------------------

=== ch8_intro ===
# CLEAR
# IMAGE: images/cemetery.jpg
Chapter 8: The Medallion of Responsibility # CLASS: chapter
Franklin unfolds the riddle at the cemetery gate.
+ [Read the riddle] -> new_riddle

=== ch8 ===
# CLEAR
# IMAGE: images/map.jpg
The four friends gather their supplies and begin their journey to the southern pasture. The windmill's tall steel tower can be seen from far across the grass.
Earlier that morning, Franklin promised Erin that he would check the water troughs out here. With all the excitement surrounding the discovery of the medallions, he has nearly forgotten.
As they approach, Simon notices several cattle gathered around a water trough. "Why aren't they drinking?"
Franklin walks over to investigate. The trough is nearly empty, and the cattle are becoming restless. Off in the distance stands the old windmill. They are so close to finding the eighth medallion.
"We could find the medallion first and come back afterward," suggests Bandit.
- (promise)
+ ["I promised Erin. These cattle are depending on me."] -> duty
* ["Good idea. Medallion first, trough afterward."] -> whoa("Franklin made a promise this morning, and these cattle are thirsty now. A Guardian does not measure duty by convenience. What did he promise Erin?") -> promise

= duty
Franklin thinks for a moment. "I promised Erin that I would check the water troughs. These cattle are depending on me. Finding the medallion will have to wait."
He discovers that a fallen branch has damaged the pipe supplying water to the trough.
-> pipe

= pipe
- (opts)
* [Try to push the broken pipe back together]
    Franklin shoves the two ends of the pipe together. Water sprays out sideways, straight up his nose, and the pipe comes apart worse than before.
    Some jobs need tools, and somebody who knows how to use them.
    -> opts
+ [Call Erin on the walkie-talkie]
    He calls Erin on his walkie-talkie and explains what he has found.
    While waiting for help, Franklin and his friends clear the fallen branches from around the trough.
    ++ [Help Erin with the repairs] -> repair

= repair
# CLEAR
# IMAGE: images/map.jpg
When Erin arrives with tools and replacement fittings, they help her complete the repairs.
Soon, fresh water begins flowing into the trough. The thirsty cattle gather around and begin drinking.
"Thank you for taking care of your responsibilities," Erin tells Franklin. "The animals on this ranch depend on us to do the things we promise to do."
+ [Continue to the old windmill] -> mill

= mill
With their work completed, the four friends continue toward the old windmill.
Its rusty blades creak as they slowly turn in the afternoon breeze. Tall grass surrounds the tower, and the remains of an old wooden water trough lie nearby.
Simon spots something unusual on one of the limestone foundation blocks. "Franklin! Look at this!"
Carved into the stone is a small red star.
+ [Brush away the dirt] -> panel

= panel
Franklin brushes away the dirt and discovers a removable stone panel. Behind it, tucked inside a hollow in the foundation, is another weathered metal box.
+ [Open the box] -> got

= got
# CLEAR
# IMAGE: images/windmill.jpg
The friends gather around as Franklin opens the box.
Inside is the eighth medallion. Its bronze surface bears a red star surrounded by the image of an old windmill. Across the top is a single word: RESPONSIBILITY.
"A Guardian does not measure duty by convenience, but by the needs of those who depend upon him." # CLASS: letter
Ellie smiles. "Franklin, you earned that medallion before we even got here."
Franklin looks back toward the cattle drinking from the freshly filled water trough. He realizes that being a Guardian of Los Gatitos isn't simply about collecting ten medallions. It's about becoming the kind of Ranger who deserves to carry them.
-> award ->
In the box is one more riddle.
+ [Read the riddle] -> ch9_intro

// ---------------------------------------------------------------------------
// Chapter 9: The Medallion of Teamwork
// ---------------------------------------------------------------------------

=== ch9_intro ===
# CLEAR
# IMAGE: images/windmill.jpg
Chapter 9: The Medallion of Teamwork # CLASS: chapter
The next riddle leaves the friends somewhat puzzled.
+ [Read the riddle] -> new_riddle

=== ch9 ===
# CLEAR
# IMAGE: images/map.jpg
When they arrive at the remains of the old bell tower, they discover that the wooden structure has collapsed. The heavy iron bell rests on its side, surrounded by fallen timbers, tall grass and tangled brush.
Franklin notices a small red star carved into one of the limestone foundation stones beneath the fallen framework. "There it is!" he exclaims.
Unfortunately, a large wooden timber blocks access to the stone.
- (opts)
+ {alone_tries < 2} [Franklin pushes the timber by himself]
    ~ alone_tries += 1
    { alone_tries == 1:
        Franklin tries to move it, but it is much too heavy. It does not so much as wobble.
        -> opts
    - else:
        -> whoa("One kitten cannot move that timber, however hard he pushes. There are four friends standing here, and each one is good at something different. Who could Franklin ask?") -> opts
    }
* [Franklin and Ellie push it together]
    Ellie joins him, but even together they can barely move it. The timber shifts the width of a whisker and settles back.
    -> opts
+ [Ask all the friends what they think]
    -> plan

= plan
Simon studies the timber and the surrounding rocks. "What if we use a lever?" he suggests.
A lever needs a long, sturdy branch. Who should look for one?
- (branch)
* [Simon]
    Simon finds a splendid branch and pulls with all his might. The branch does not notice. It is forty times his size.
    -> branch
* [Franklin]
    Franklin pokes about in the brush and comes back with a stick. It snaps the moment he leans on it.
    -> branch
+ [Bandit, from the air]
    Bandit flies above the ruins and spots a long, sturdy branch nearby.
    -> rock

= rock
The lever needs something to rest on. Ellie finds a large rock that can serve as a fulcrum.
After making sure the surrounding debris is stable, the friends work together to position the branch beneath the fallen timber. Now, who should do what?
+ [Franklin and Ellie push down. Simon watches the timber. Bandit guides from above.] -> lift
+ [Everybody pushes down at once, as hard as they can] -> all_push

= all_push
Four friends pile onto the end of the branch. It dips, the timber lifts, and nobody at all is watching where it goes. It swings sideways and drops back with a crash.
"We need eyes as well as paws," says Simon, from behind a rock.
+ [Franklin and Ellie push down. Simon watches the timber. Bandit guides from above.] -> lift

= lift
# CLEAR
# IMAGE: images/bell.jpg
Franklin and Ellie push down on the branch while Simon watches the timber's movement from a safe distance. Bandit guides them from above.
Slowly, the timber shifts just enough to expose the foundation stone. "We did it!" Ellie cheers.
Franklin brushes away the dirt surrounding the stone. Behind a small removable panel, he discovers another weathered metal box.
+ [Open the box] -> got

= got
# CLEAR
# IMAGE: images/bell.jpg
The four friends gather around as Franklin opens it. Inside is the ninth medallion: TEAMWORK.
"The strength of a Guardian is not measured by what he can accomplish alone, but by what he can accomplish with others." # CLASS: letter
Franklin looks at his friends. "Bandit found the branch, Ellie found the rock, Simon figured out how to move the timber, and we all worked together."
Franklin realizes that a good Ranger doesn't need to have all the answers. Sometimes the most important thing a leader can do is recognize the abilities of others and bring them together.
-> award ->
Inside the box is one final parchment scroll. Only one medallion remains.
+ [Unroll the final scroll] -> ch10_intro

// ---------------------------------------------------------------------------
// Chapter 10: The Medallion of Loyalty
// ---------------------------------------------------------------------------

=== ch10_intro ===
# CLEAR
# IMAGE: images/bell.jpg
Chapter 10: The Medallion of Loyalty # CLASS: chapter
Franklin carefully unrolls the final scroll. It is the longest riddle of all.
+ [Read the riddle] -> new_riddle

=== ch10 ===
# CLEAR
# IMAGE: images/map.jpg
Excited by their discovery, Franklin and his friends set out along an old trail leading toward the western hills.
The trail is difficult to follow. Years of neglect have allowed tall grass, cedar trees and thorny bushes to grow across it. Bandit flies ahead, looking for signs of the old trail.
As they make their way up the hillside, Simon slips on some loose rocks and injures his ankle. He tries to stand but quickly sits back down.
"Go ahead without me," Simon tells Franklin. "You're so close to finding the last medallion. I'll wait here until you return."
+ [Look toward the top of the hill] -> decide

= decide
# CLEAR
# IMAGE: images/map.jpg
Franklin looks toward the top of the hill. The sun is beginning to set, and he knows they are running out of daylight.
For a moment, he thinks about how exciting it will be to finally hold all ten medallions.
Then he looks at Simon.
- (friend)
+ ["We started this adventure together, and we're going to finish it together."] -> together
+ ["Let's get you home, Simon. The medallion can wait for another day."] -> home
* ["I'll be quick. Wait here, and I'll come straight back."] -> whoa("Simon is hurt, and the sun is going down. The riddle warned that neither gold nor fortune should make you leave a friend to fall. What matters more than the last medallion?") -> friend

= together
Ellie removes the first-aid kit from her backpack and checks Simon's ankle. Franklin contacts Erin on his walkie-talkie to let her know what has happened.
After resting and making sure Simon can comfortably continue, the friends slowly resume their journey, with Franklin and Ellie helping Simon along the trail. Bandit flies ahead to make sure the remaining path is clear.
+ [Climb on, slowly, together] -> top

= home
Ellie wraps Simon's ankle with a bandage from her first-aid kit, and Franklin calls Erin on his walkie-talkie. Together they help Simon down the hill, one careful step at a time. The sun sets behind them, and nobody looks back at it.
The next evening Simon's ankle is rested and wrapped, and the four friends set out again. This time they go slowly, with Franklin and Ellie helping Simon along the trail and Bandit flying ahead.
+ [Climb on, slowly, together] -> top

= top
# CLEAR
# IMAGE: images/bench.jpg
As they reach the top of the hillside, the trees begin to thin. Before them stretches a beautiful view of Los Gatitos Ranch. In the distance, they can see the red barn, the ranch house, the fishing pond and the old windmill.
"Look over there!" Bandit calls.
Partially hidden beneath the spreading branches of an old live oak tree is a weathered limestone bench. Tall grass grows around its legs, and moss and lichen cover much of its surface.
+ [Clear away the fallen branches] -> seat

= seat
The friends clear away the fallen branches and brush the leaves from the bench.
Simon notices something carved into the stone. It is a small red star. More than a hundred years of wind, rain and sunlight have left it barely visible.
Beneath the bench, Franklin discovers a loose, flat stone. He carefully moves it aside, revealing a small hollow containing the final weathered metal box.
Franklin places the box on the bench and invites Simon, Ellie and Bandit to gather around. "This one belongs to all of us," he says.
+ [Open the box together] -> got

= got
# CLEAR
# IMAGE: images/bench.jpg
Inside the box rests a bronze medallion bearing two clasped hands beneath a single red star. Across the top is the word LOYALTY.
Beneath the medallion is a parchment scroll.
-> award ->
+ [Read the scroll] -> epilogue

// ---------------------------------------------------------------------------
// Epilogue: The Legacy of the Guardians
// ---------------------------------------------------------------------------

=== epilogue ===
# CLEAR
# IMAGE: images/bench.jpg
Epilogue: The Legacy of the Guardians # CLASS: chapter
Franklin carefully opens the scroll and reads the handwritten message left by William Forest Brocket.
To those who have completed this journey, # CLASS: letter
If you have found these ten medallions but have lost your friends along the way, you have missed the greatest treasure of all. # CLASS: letter
The strength of Los Gatitos Ranch has never been found in its land, its buildings or its wealth. It is found in those who remain faithful to one another. # CLASS: letter
Carry these values with you wherever your adventures may lead, and you shall truly be Guardians of Los Gatitos. # CLASS: letter
Captain William Forest Brocket # CLASS: letter signed
+ [Fold the letter] -> lessons

=== lessons ===
# CLEAR
# IMAGE: images/bench.jpg
Franklin carefully folds the letter and places it back inside the box. He sits on the old stone bench with Ellie and Simon while Bandit perches beside them. Together, they watch the sun slowly disappear beyond the Texas Hill Country.
Franklin thinks about everything they have learned.
Curiosity taught them to ask questions. # CLASS: lesson
Patience taught them to slow down. # CLASS: lesson
Perseverance taught them not to give up. # CLASS: lesson
Courage taught them to face their fears. # CLASS: lesson
Honesty taught them to recognize the truth. # CLASS: lesson
Compassion taught them to care for others. # CLASS: lesson
Respect taught them to recognize the worth of every individual. # CLASS: lesson
Responsibility taught them to keep their promises. # CLASS: lesson
Teamwork taught them to recognize the strengths of others. # CLASS: lesson
And loyalty taught them never to leave a friend behind. # CLASS: lesson
+ [Watch the last of the light] -> the_end

=== the_end ===
# CLEAR
# IMAGE: images/bench.jpg
# ENDING: good
They have found ten medallions, but they have discovered something far more valuable.
Franklin looks at his friends and smiles. The real treasure of the Guardians of Los Gatitos was never gold or silver. It was the friendships they shared, the values they lived by and the promises they kept to one another.
More than a hundred years have passed since Captain Brocket hid the medallions, but the values of the Guardians have not been forgotten. Their legacy lives on through a new generation.
What was good enough for the Guardians of Los Gatitos would be good enough for the Red Dot Rangers. # CLASS: end
Franklin has earned all ten medallions. He, Ellie, Simon and Bandit are Guardians of Los Gatitos! # CLASS: badge
{ whoas == 0 and hints == 0:
    Along the trail: no wrong turns and no hints. A perfect trail! # CLASS: tally
- else:
    Along the trail: {whoas} wrong {whoas == 1:turn|turns} and {hints} {hints == 1:hint|hints}. # CLASS: tally
}
As the last rays of sunlight disappear over the western hills, Franklin looks toward the ranch below. He wonders what their next adventure might be.
-> END
