// Franklin and the Red Dot Ranger: an interactive story
// Adapted from the picture book by Richard Hildreth.
//
// HOW THIS FILE WORKS
//   * Each "page" of the book is a knot (=== name ===).
//   * Good choices (+) move the story forward.
//   * Wrong-turn choices (*) lead to a "Stop and think" moment, then send
//     the reader back to try again. A * choice is "once only", so after
//     you've tried it, it disappears from the list.
//
// TAGS (read by web/index.html):
//   # IMAGE: images/pNN.jpg   show an illustration
//   # CLEAR                   start a fresh page (clear the screen)
//   # CLASS: think            style this line as a "stop and think" card
//   # CLASS: title / end      special styling

VAR stops = 0      // how many times Franklin had to stop and think

-> title

=== title ===
# CLEAR
# IMAGE: images/p01.jpg
Franklin and the Red Dot Ranger # CLASS: title
A story of never giving up on your dreams. # CLASS: subtitle
By Richard Hildreth # CLASS: byline
You help Franklin choose what to do. Pick wisely, Ranger!
+ [Start the story] -> dream

// ---------------------------------------------------------------------------
=== dream ===
# CLEAR
# IMAGE: images/p02.jpg
Franklin was a special kitten. His mom called him a handsome tabby and taught him he could be whatever he wanted to be.
Franklin wanted to be a Texas Ranger, solve mysteries and be a hero.
What should Franklin do with his big dream?
+ [Stick with his dream and work hard.]
    He was sure that if he stuck with his dreams and worked hard enough, someday that could happen.
    -> next(-> tv_shows)
* [Give up. Kittens can't be Rangers.]
    -> think(-> dream, "Remember what Mom said: Franklin can be whatever he wants to be. Big dreams don't come true if you give up before you even start.")

// ---------------------------------------------------------------------------
=== tv_shows ===
# CLEAR
# IMAGE: images/p03.jpg
Franklin loved watching TV shows about Texas Rangers. He saw them as powerful heroes who were smart, fought for truth and justice, and solved mysteries.
But his sister Ellie teased him about his dream.
How should Franklin handle Ellie's teasing?
+ [Keep going. Mom taught him not to quit.]
    Franklin did not give up. His mom taught him not to quit, and to always work hard for what he wanted.
    -> next(-> erin)
* [Hiss at Ellie and sulk under the bed.]
    -> think(-> tv_shows, "A Texas Ranger stays calm, even when someone is teasing. Sulking under the bed won't bring Franklin one paw closer to his dream.")
* [Decide Ellie must be right and quit.]
    -> think(-> tv_shows, "Someone teasing you doesn't make them right. Only Franklin gets to decide if he gives up on his dream.")

// ---------------------------------------------------------------------------
=== erin ===
# CLEAR
# IMAGE: images/p04.jpg
Erin was Franklin and Ellie's owner. She enjoyed watching her two kittens playing in the sun, chasing bugs, and doing what kittens like to do.
She knew they saw everything as a wonder. Little did she know that one of her kittens had big dreams.
+ [Turn the page] -> erin_home

// ---------------------------------------------------------------------------
=== erin_home ===
# CLEAR
# IMAGE: images/p05.jpg
One day Franklin was lying in the sun, relaxing after a big morning of chasing a fly all around the house.
Then he heard the door. Erin was home! She called Franklin and Ellie to come and see the new toys she had bought for them.
What does Franklin do?
+ [Pounce to his feet and run to Erin.]
    Franklin pounced to his feet. A good Ranger is always ready!
    -> next(-> new_toys)
* [Roll over and keep napping.]
    -> think(-> erin_home, "A Ranger is always ready for what happens next. If Franklin stays asleep, he might miss something very important.")

// ---------------------------------------------------------------------------
=== new_toys ===
# CLEAR
# IMAGE: images/p06.jpg
There was a cloth mouse filled with something that smelled good, and a plastic ball with a metal bell that jingled as it rolled.
As the kittens investigated these new toys, Franklin saw something strange: a bright red light that seemed to come out of nowhere. It darted out of his reach every time he tried to catch it.
What catches Franklin's attention?
+ [The mysterious red light.]
    Franklin's whiskers twitched. Something about that light was not ordinary.
    -> next(-> sneak)
* [The yummy-smelling cloth mouse.]
    -> think(-> new_toys, "The mouse is fun, but Rangers notice when something strange is going on. A light that moves all by itself? That's worth a closer look.")

// ---------------------------------------------------------------------------
=== sneak ===
# CLEAR
# IMAGE: images/p07.jpg
Over and over, Franklin quietly snuck up on the red dot. Just as he pounced, it moved or disappeared.
How does Franklin feel about this?
+ [This is a mystery worthy of a Texas Ranger!]
    Franklin thought to himself, "This is a mystery worthy of a Texas Ranger. I must solve it."
    -> next(-> clues)
* [Grumpy. He stomps away and gives up.]
    -> think(-> sneak, "Real mysteries are hard, and that's what makes them mysteries! A Ranger stays patient when things don't work the first time.")

// ---------------------------------------------------------------------------
=== clues ===
# CLEAR
# IMAGE: images/p08.jpg
The red dot was very strange. Sometimes it would stay in one spot. Other times it would bounce up and down.
As soon as Franklin got close, it would leap out of reach. Sometimes it even disappeared for a second and showed back up on the other side of the room.
What should a good detective do now?
+ [Watch closely and remember how it moves.]
    Franklin studied the dot. He tucked every clue away in his Ranger memory.
    -> next(-> ping_pong)
* [Chase it faster and faster!]
    -> think(-> clues, "Running harder isn't the same as thinking harder. Detectives slow down and gather clues before they act.")

// ---------------------------------------------------------------------------
=== ping_pong ===
# CLEAR
# IMAGE: images/p09.jpg
Sometimes the light went back and forth in front of Franklin and his sister like a ping-pong ball.
Sometimes it circled him and made him look like he was chasing his tail.
The dot is spinning around Franklin. What now?
+ [Stop spinning and look around the room.]
    Franklin sat down, let his head stop spinning, and looked around the room instead of at the dot.
    -> next(-> laughing)
* [Keep spinning. He's sure to catch it this time!]
    -> think(-> ping_pong, "Round and round and round... and now Franklin is dizzy! Doing the same thing over and over won't solve the mystery. Try something different.")

// ---------------------------------------------------------------------------
=== laughing ===
# CLEAR
# IMAGE: images/p10.jpg
Franklin noticed something. Whenever the light appeared, Erin was always sitting nearby, laughing at her two kittens trying to catch it.
Erin laughed and laughed as the light flashed out of reach.
What does Franklin make of this clue?
+ [That's a clue! Erin is always there when the light shows up.]
    Franklin narrowed his eyes. A good Ranger notices who is always around when something happens.
    -> next(-> on_the_case)
* [The dot must be a ghost! Hide!]
    -> think(-> laughing, "Rangers look for real answers, not spooky ones. Who is always nearby when the dot appears? That's the clue to follow.")

// ---------------------------------------------------------------------------
=== on_the_case ===
# CLEAR
# IMAGE: images/p11.jpg
Little did Erin know that Franklin M. Kitten, famous Texas Ranger, was now on the case. The case of the mysterious red dot was going to be solved by Franklin, the Red Dot Ranger.
Franklin thought hard about what the light could be.
How does Franklin crack the case?
+ [Keep thinking. He even dreams about it!]
    He even dreamed about it, and what he would do if he could catch it. He was determined to prove himself worthy of being a Texas Ranger.
    -> next(-> figured_out)
* [Blame Ellie. She must be doing it!]
    -> think(-> on_the_case, "Ellie gets chased by the dot too, so she can't be the one doing it. A good Ranger never blames someone without evidence. Follow the clues!")

// ---------------------------------------------------------------------------
=== figured_out ===
# CLEAR
# IMAGE: images/p12.jpg
One afternoon, he figured it out.
"Just wait until Erin gets home," Franklin thought. "I will show her."
+ [Turn the page] -> the_test

// ---------------------------------------------------------------------------
=== the_test ===
# CLEAR
# IMAGE: images/p13.jpg
When Erin came home, Franklin and Ellie ran to greet her. Erin scratched both of them behind the ears. Oh, how Franklin loved those scratches.
Erin sat on the couch. Franklin knew the red light would appear soon. Time to test his theory!
How should Franklin wait for the dot?
+ [Sit calmly and look off into space.]
    Franklin sat on the floor and looked off into space, as if he didn't care at all. Then it appeared: the red light, about two feet in front of him.
    -> next(-> attack_position)
* [Run around the room so the dot will come out.]
    -> think(-> the_test, "Franklin already knows he can't win a chase around the room. A clever Ranger stays calm so nobody guesses what he's planning.")

// ---------------------------------------------------------------------------
=== attack_position ===
# CLEAR
# IMAGE: images/p14.jpg
The light moved side to side very slowly, trying to get him to chase it around the room again.
He knew he could never win that way, so he got into his attack position. He arched his back and wiggled his tail back and forth.
When the time was right, just as the light jumped in front of him, he jumped...
Where does Franklin pounce?
+ [Spin around and pounce on Erin's hand!]
    -> caught
* [Straight onto the red dot.]
    -> think(-> attack_position, "Franklin has pounced on that dot a hundred times, and it always gets away. Remember the clue: where does the light come from?")
* [Onto Ellie, just to be safe.]
    -> think(-> attack_position, "Poor Ellie! She's not the suspect. Think about the clues. Who is always nearby, laughing, when the light appears?")

// ---------------------------------------------------------------------------
=== caught ===
# CLEAR
# IMAGE: images/p15.jpg
He didn't jump on the light. No, he spun around and jumped on Erin's hand!
In her hand was a little laser toy that made the red light. Franklin had figured it out. He had caught the red dot!
+ [Turn the page] -> the_end

// ---------------------------------------------------------------------------
=== the_end ===
# CLEAR
# IMAGE: images/p16.jpg
The next day Ellie went on and on at breakfast about how her brother Franklin had solved the case of the mysterious red dot.
She must have told her mom five times about how brave and smart Franklin had been.
Case closed, Red Dot Ranger! # CLASS: end
{
- stops == 0:
    You solved the mystery without a single wrong turn. That's real Texas Ranger thinking! # CLASS: badge
- stops == 1:
    You stopped to think just once and found your way. That's how Rangers learn! # CLASS: badge
- else:
    You stopped to think {stops} times, and you never gave up. Just like Franklin! # CLASS: badge
}
+ [Read again] -> reset

=== reset ===
~ stops = 0
// Restarting cleanly is handled by the web page (it reloads the story),
// but this keeps the counter right if played in Inky.
-> title

// ===========================================================================
// Helpers
// ===========================================================================

// Shown after a good choice: a short pause before turning the page.
=== next(-> to) ===
+ [Turn the page] -> to

// A "stop and think" moment for a wrong turn.
=== think(-> back_to, message) ===
~ stops++
# CLEAR
Whoa there, partner! Stop and think. # CLASS: think-title
{message} # CLASS: think
+ [Go back and choose again] -> back_to
