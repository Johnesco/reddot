// Franklin and the Red Dot Ranger: the BRANCHING version
// Adapted from the picture book by Richard Hildreth.
//
// Unlike story.ink (where wrong turns send you back), this version really
// branches. Some side paths rejoin the main story, and some lead to an
// unhappy ending where the reader has to start over.
//
// CONVENTIONS (the chart page is generated from this file, so keep to them):
//   === knot ===  // Short name        one knot = one page; the comment is its chart title
//   # IMAGE: images/pNN.jpg            illustration for the page
//   # ENDING: bad   or   # ENDING: good   marks an ending page (then -> END)
//   + [choice text] -> knot            every choice on one line, text lives in the knots
//   + {condition} [choice] -> knot     a choice that only shows sometimes
//   {knot_name: text}                  a line that only shows if that page was visited
//   {knot_name: text|other text}       ...with an "otherwise" version

-> title

=== title ===  // Title page
# CLEAR
# IMAGE: images/p01.jpg
Franklin and the Red Dot Ranger # CLASS: title
A story of never giving up on your dreams. # CLASS: subtitle
By Richard Hildreth # CLASS: byline
Your choices decide how the case turns out. Choose carefully, Ranger!
+ [Start the story] -> dream

=== dream ===  // Franklin's dream
# CLEAR
# IMAGE: images/p02.jpg
Franklin was a special kitten. His mom called him a handsome tabby and taught him he could be whatever he wanted to be.
Franklin wanted to be a Texas Ranger, solve mysteries and be a hero.
He was sure that if he stuck with his dreams and worked hard enough, someday that could happen.
+ [Turn the page] -> teasing

=== teasing ===  // Ellie's teasing
# CLEAR
# IMAGE: images/p03.jpg
Franklin loved watching TV shows about Texas Rangers. He saw them as powerful heroes who were smart, fought for truth and justice, and solved mysteries.
But his sister Ellie teased him about his dream. "Kittens can't be Rangers," she said.
What does Franklin do?
+ [Keep his dream. Mom taught him not to quit.] -> erin
+ [Decide Ellie is right and give up.] -> end_shelf
+ [Tease Ellie right back.] -> squabble

=== squabble ===  // The squabble
# CLEAR
# IMAGE: images/p03.jpg
"Oh yeah?" said Franklin. "Well, your tail looks like a bottle brush!"
"Rangers don't have whiskers!" said Ellie.
Soon they were rolling across the rug in a hissing, spitting ball of fur. When they finally stopped, nobody had won and both of them felt a little bad.
Franklin still had his dream. But now his sister wasn't speaking to him.
+ [Turn the page] -> erin

=== end_shelf ===  // The Dream on the Shelf
# CLEAR
# IMAGE: images/p03.jpg
# ENDING: bad
The Dream on the Shelf # CLASS: end-title
Franklin stopped watching his Ranger shows. He stopped practicing his pounce.
When a mysterious red light showed up one day, he chased it for a while like any other kitten, and never once wondered where it came from.
The mystery of the red dot was never solved, because the one kitten who could have solved it had stopped believing he could. # CLASS: end-note
-> END

=== erin ===  // Meet Erin
# CLEAR
# IMAGE: images/p04.jpg
Erin was Franklin and Ellie's owner. She enjoyed watching her two kittens playing in the sun, chasing bugs, and doing what kittens like to do.
She knew they saw everything as a wonder. Little did she know that one of her kittens had big dreams.
+ [Turn the page] -> erin_home

=== erin_home ===  // Erin comes home
# CLEAR
# IMAGE: images/p05.jpg
One day Franklin was lying in the sun, relaxing after a big morning of chasing a fly all around the house.
He pounced to his feet when he heard Erin come home. She called Franklin and Ellie to come and see the new toys she had bought for them.
+ [Turn the page] -> new_toys

=== new_toys ===  // The new toys
# CLEAR
# IMAGE: images/p06.jpg
There was a cloth mouse filled with something that smelled good, and a plastic ball with a metal bell that jingled as it rolled.
As the kittens investigated these new toys, Franklin saw something strange. A mysterious bright red light seemed to come out of nowhere.
What catches Franklin's attention?
+ [The mysterious red light.] -> sneak
+ [The yummy-smelling cloth mouse.] -> mouse

=== mouse ===  // The cloth mouse
# CLEAR
# IMAGE: images/p06.jpg
Franklin grabbed the cloth mouse with both paws, kicked it with his back feet, and rolled all the way over. It was the best mouse ever.
Then the red light slid right across the mouse's nose.
Franklin froze. He batted at it, and his paw went straight through! No toy he had ever met could do that.
+ [Forget the mouse. Follow that light!] -> sneak

=== sneak ===  // A mystery to solve
# CLEAR
# IMAGE: images/p07.jpg
Over and over, Franklin quietly snuck up on the red dot. Just as he pounced on it, it moved or disappeared.
Franklin thought to himself, "This is a mystery worthy of a Texas Ranger. I must solve it."
How should Ranger Franklin start his investigation?
+ [Watch closely and gather clues.] -> clues
+ [Chase it faster than ever.] -> chase
+ [Ask Ellie to be his partner.] -> partners

=== chase ===  // The big chase
# CLEAR
# IMAGE: images/p09.jpg
Franklin ran. The dot zipped left, so Franklin zipped left. The dot circled him, so Franklin circled too, round and round, until he was chasing his own tail.
He skidded into the couch with a thump. The room was spinning, and the dot wasn't even out of breath.
What now?
+ [Sit down, catch his breath, and start thinking.] -> clues
+ [Chase it even harder!] -> end_dizzy

=== end_dizzy ===  // Too Dizzy to Detect
# CLEAR
# IMAGE: images/p09.jpg
# ENDING: bad
Too Dizzy to Detect # CLASS: end-title
Franklin chased until his legs wobbled and his eyes went swirly. Then he flopped onto the rug and fell fast asleep.
He chased the dot the same way the next day, and the day after that. He got very fast and very tired, but he never got any closer.
Running harder is not the same as thinking harder. The case of the red dot went unsolved. # CLASS: end-note
-> END

=== partners ===  // Deputy Ellie
# CLEAR
# IMAGE: images/p09.jpg
{squabble: Ellie flicked her tail. "After you teased me this morning? Say sorry first." Franklin's ears drooped. "I'm sorry, Ellie," he said, and he meant it.}
"Deputy Ellie," said Franklin, "you chase the dot. I'll watch."
Ellie chased the light back and forth like a ping-pong ball. With his sister doing the running, Franklin could finally sit still and study it.
"It never gets tired," panted Ellie. "And it never makes a sound," said Franklin. Two Rangers were better than one.
+ [Compare notes with Deputy Ellie.] -> laughing

=== clues ===  // Gathering clues
# CLEAR
# IMAGE: images/p08.jpg
Franklin thought this red dot was very strange. Sometimes it would stay in one spot. Other times it would bounce up and down.
As soon as he got close, it would leap out of his reach. Sometimes it would even disappear for a second and then show back up on the other side of the room.
Franklin tucked every clue away in his Ranger memory.
+ [Turn the page] -> laughing

=== laughing ===  // Erin is laughing
# CLEAR
# IMAGE: images/p10.jpg
Then Franklin noticed something. Whenever the light appeared, Erin was always sitting nearby, laughing at her two kittens trying to catch it.
Erin laughed and laughed as the light flashed out of reach, just as they were about to catch it.
What is Franklin's theory?
+ [Erin has something to do with it.] -> on_the_case
+ [The dot is a ghost!] -> ghost
+ {not partners} [Ellie is doing it!] -> accuse

=== ghost ===  // The ghost theory
# CLEAR
# IMAGE: images/p10.jpg
A ghost! Franklin dove under the couch with his tail puffed up like a bottle brush.
From the shadows he watched the ghost light glide across the rug. But from down here he had a new view. He could see Erin's hand, and something small and shiny in it.
What does Franklin do?
+ [Ghosts don't hold shiny things. Come out and investigate.] -> on_the_case
+ [Too spooky. Stay under the couch.] -> end_scaredy

=== end_scaredy ===  // The Scaredy-Cat
# CLEAR
# IMAGE: images/p10.jpg
# ENDING: bad
The Scaredy-Cat # CLASS: end-title
From then on, whenever the red light appeared, Franklin hid under the couch until it went away. Ellie chased it alone.
Erin wondered why her brave little tabby had gone so shy.
A Ranger looks for real answers. This one stayed hidden, and so did the truth. # CLASS: end-note
-> END

=== accuse ===  // Blaming Ellie
# CLEAR
# IMAGE: images/p10.jpg
"It's YOU!" said Franklin, pointing a paw at his sister.
Ellie's whiskers drooped. "Me? I've been chasing it right next to you!"
She was right. The dot had bounced off Ellie's nose just as often as his own. Franklin's ears went flat. A good Ranger never blames anyone without evidence.
"I'm sorry, Ellie," he said. Then he looked around the room for someone who was NOT chasing the dot.
+ [Follow the evidence.] -> on_the_case

=== on_the_case ===  // On the case
# CLEAR
# IMAGE: images/p11.jpg
Little did Erin know that Franklin M. Kitten, a famous Texas Ranger, was now on the case. The case of the mysterious red dot was going to be solved by Franklin, the Red Dot Ranger.
Franklin thought hard about what the light could be. He even dreamed about it and what he would do if he could catch it.
He was determined to prove himself worthy of being a Texas Ranger. He was determined to solve this case.
+ [Turn the page] -> figured_out

=== figured_out ===  // He figures it out
# CLEAR
# IMAGE: images/p12.jpg
One afternoon, he figured it out.
"Just wait until Erin gets home," Franklin thought. "I will show her."
+ [Turn the page] -> the_test

=== the_test ===  // The test
# CLEAR
# IMAGE: images/p13.jpg
As Erin came home, Franklin and Ellie both ran to greet her. Erin bent down and scratched both of them behind the ears. Oh, how Franklin loved those scratches.
Erin set her stuff down and sat on the couch. Franklin knew he would soon see the mysterious red light, and he was eager to test his theory.
How should Franklin wait for the dot?
+ [Sit calmly and look off into space.] -> attack_position
+ [Stare straight at Erin's hand.] -> stare

=== stare ===  // The suspect is tipped off
# CLEAR
# IMAGE: images/p13.jpg
Franklin sat right in front of the couch and stared at Erin's hand. He stared and stared.
"What are you looking at, silly?" Erin laughed. She tucked something into her pocket and picked up her book instead.
No red dot came out that night. Franklin had tipped off his suspect! A clever Ranger never shows what he is planning.
+ [Try again tomorrow, and play it cool this time.] -> attack_position

=== attack_position ===  // The pounce
# CLEAR
# IMAGE: images/p14.jpg
Franklin sat on the floor and looked off into space, as if he didn't care at all. Then it appeared. The red light was about two feet in front of him, moving side to side very slowly, trying to get him to chase it around the room again.
He knew he could never win that way, so he got into his attack position. He arched his back and wiggled his tail back and forth.
Slowly he got ready to pounce and, when the time was right, just when the light jumped in front of him, he jumped.
Where does Franklin pounce?
+ [Spin around and pounce on Erin's hand!] -> caught
+ [Straight onto the red dot.] -> end_got_away

=== end_got_away ===  // The One That Got Away
# CLEAR
# IMAGE: images/p14.jpg
# ENDING: bad
The One That Got Away # CLASS: end-title
Franklin landed right on the dot. For one second it glowed on top of his paw. Then it slid away, just like always.
Erin laughed, yawned, and dropped a little toy into a drawer.
Franklin had the right answer all along. But at the last moment he didn't trust it, and the red dot got away. # CLASS: end-note
-> END

=== caught ===  // Caught!
# CLEAR
# IMAGE: images/p15.jpg
But he didn't jump on the light. No, he spun around and jumped on Erin's hand.
In her hand was a little laser toy that made the red light. He had figured it out and caught the red dot.
+ [Turn the page] -> the_end

=== the_end ===  // Case closed
# CLEAR
# IMAGE: images/p16.jpg
# ENDING: good
The next day Ellie went on and on at breakfast about how her brother Franklin had solved the case of the mysterious red dot.
{partners: She must have told her mom five times about how Ranger Franklin and Deputy Ellie had cracked the case together.|She must have told her mom five times about how brave and smart Franklin had been.}
Case closed, Red Dot Ranger! # CLASS: end
-> END
