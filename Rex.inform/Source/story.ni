"Where is Rex" by Luka Segovic

Release along with an interpreter.
Release along with a website.
Release along with the introductory booklet.

When play begins:
	say "It is late afternoon. You come home and find the garden gate wide open. Rex is gone! You have to find him before dark."
	
Home is a room. The description is "Your cosy home. Rex's empty basket is by the wall, next to an old drawer. The yard is to the south."
Figure of Home is the file "soba.jpg".
After looking in Home for the first time:
	display Figure of Home;
	continue the action.

The Yard is south of Home. The description is "A small garden with thick bushes. The gate to Maple Street is wide open to the south. Your house is to the north."
Figure of Yard is the file "vrt.jpg".
After going to the Yard for the first time:
	display Figure of Yard;
	continue the action.

Maple Street is south of the Yard. The description is "A quiet street lined with old maples. You can see the bakery to the west, your neighbour's shed to the east and the park to the south. Your yard is to the north."
Figure of Maple Street is the file "ulica.jpg".
After going to Maple Street for the first time:
	display Figure of Maple Street;
	continue the action.

The Bakery is west of Maple Street. The description is "The warm smell of fresh bread fills the air. The street is back to the east."
After going to the Bakery for the first time:
	display the Figure of Bakery;
	continue the action.

The Shed is a room. The description is "Mr Novak's old shed, full of tools and dust. The street is back to the west."

The Park is south of Maple Street. The description is "Tall trees, a few benches and a bicycle track. Maple Street is to the north and a forest path leads south."
After going to the Park for the first time:
	display the Figure of Park;
	continue the action.

Forest Path is south of the Park. The description is "A narrow path between dark trees. [if the bridge is broken]The wooden bridge to the south is broken[otherwise]A plank now covers the gap in the bridge to the south[end if]. The park is to the north."
After going to Forest Path for the first time:
	display the Figure of Broken Bridge;
	play the Sound of Barking;
	continue the action.

Old Mill is south of Forest Path. The description is "An abandoned mill with a broken wheel. The path back is to the north."
After going to Old Mill for the first time:
	display the Figure of Old Mill;
	continue the action.

The carrying capacity of the player is 3.

The backpack is a player's holdall in Home. It is wearable. The description is "Your old backpack. There is plenty of room inside."

After taking the backpack for the first time:
    now the player wears the backpack;
    say "You put on your backpack. Now your hands are free for other things."

The drawer is in Home. It is a closed and openable container. It is scenery. The description is "An old wooden drawer. Who knows what's inside?"
Figure of the drawer is the file "ladica.jpg".
After opening the drawer for the first time:
	display the Figure of the drawer;
	continue the action.

Some batteries are in the drawer. The description is "Two fresh batteries at full charge."

A dog photo is in the drawer. Understand "photo" or "picture" as the dog photo. The printed name is "photo of Rex". The description is "Rex with his tongue out, looking very happy."

The flashlight is a device in Home. The flashlight can be loaded or unloaded. It is unloaded. The flashlight has a number called charge. The charge of the flashlight is 20. The description is "A small flashlight. It can be loaded with batteries."

Check switching on the flashlight when the flashlight is unloaded:
    say "Click. Nothing happens. The flashlight is out of power." instead;

Instead of inserting the batteries into the flashlight:
    now the flashlight is loaded;
    remove the batteries from play;
    say "You insert the batteries into the flashlight. It is now loaded and ready to use."

Carry out switching on the flashlight:
	now the flashlight is lit.

After switching on the flashlight:
	say "Click. The flashlight turns on, illuminating your surroundings."

Carry out switching off the flashlight:
	now the flashlight is unlit.

After switching off the flashlight:
	say "Click. The flashlight turns off."
Every turn when the flashlight is switched on:
	decrement the charge of the flashlight;
	if the charge of the flashlight is 5:
		say "The flashlight is starting to flicker. The batteries are running out of power.";
	if the charge of the flashlight is 0:
		now the flashlight is switched off;
		now the flashlight is unlit;
		now the flashlight is unloaded;
		now the charge of the flashlight is 20;
		move the batteries to the drawer;
		say "The flashlight goes out. The batteries are dead. There should be spare ones in the drawer back home.";

The Shed is dark.
Shed seen is a truth state that varies.

Every turn when the location is the Shed and Shed seen is false:
	unless in darkness:
		now Shed seen is true;
		display the Figure of Shed.

A leash is in the Yard. The description is "Rex's leash."

Some bushes are in the Yard. They are scenery. Understand "bush" as the bushes. The description is "Thick green bushes."

The tennis ball is a thing. The description is "Rex's favourite ball, a bit chewed."

Instead of examining or searching the bushes when the tennis ball is off-stage:
	move the tennis ball to the Yard;
	say "You push the branches aside and find Rex's tennis ball!"

Trust relates various people to various people. The verb to trust means the trust relation.

Ana is a woman in the Bakery. The description is "That is Ana, the baker. She is covered in flour and she is smiling."

Mr Novak is a man in the Maple Street. Understand "neighbour" as Mr Novak. The description is "Your elderly neighbour. He is wearing a straw hat and a blue shirt."

Filip is a man in the Park. Understand "boy" as Filip. The description is "A boy leaning on his bicycle."

The loaf of bread is a thing. The description is "A warm loaf of bread."

The sausage is a thing. The description is "A smoked sausage. Any dog would like to have a bite."

Table of Conversations
speaker	topic	reply
Ana	"rex/dog"	"'A dog ran past my window. If you have a picture, show it to me.'"
Ana	"sausage"	"'Sausages are for people I can rely on.'"
Mr Novak	"rex/dog"	"'I saw something running south, but I can't see much without my glasses.'"
Mr Novak	"glasses"	"'I lost them somewhere near the park.'"
Mr Novak	"shed/key"	"'The key? I can't find it without my glasses.'"
Filip	"rex/dog"	"'A dog? I heard barking beyond the forest.'"
Filip	"glasses"	"'I found a pair. I might swap them for something fun.'"

Instead of asking someone about something:
	repeat through the Table of Conversations:
		if the speaker entry is the noun and the topic understood includes the topic entry:
			say "[reply entry][paragraph break]";
			rule succeeds;
	say "[The noun] shrugs.";

Instead of showing the dog photo to Ana:
	if the loaf of bread is off-stage and Ana does not trust the player:
		move the loaf of bread to the player;
		say "'That's him! He ran towards the park. Could you take this bread to Mr Novak first?' Ana hands you a loaf.";
	otherwise:
		say "'Yes, that's your Rex,' says Ana."

Instead of giving the loaf of bread to Mr Novak:
	remove the loaf of bread from play;
	now Ana trusts the player;
	say "'Fresh bread from Ana! Thank you,' says Mr Novak."

Every turn when the player is in the Bakery and Ana trusts the player and the sausage is off-stage:
	move the sausage to the player;
	say "'Mr Novak called to thank me,' says Ana. 'Here, take this sausage for your dog.'"

The shed door is a door. It is east of Maple Street and west of the Shed. It is scenery and locked. The description of shed door is "A rusty old door.[if the shed door is locked] It is locked.[end if]". The shed key unlocks it. 
The shed key is a thing. The description is "A small rusty key."
The reading glasses are a thing. The reading glasses are plural-named. The description is "Mr Novak's reading glasses."
The wooden plank is a thing. The wooden plank is in the Shed. The description is "A long, solid plank."
The bridge is scenery in Forest Path. The bridge can be broken or repaired. The bridge is broken. The description is "[if the bridge is broken]Several boards are missing. You need something long and solid.[otherwise]It looks safe enough to walk on.[end if]"

Instead of giving the tennis ball to Filip:
	move the tennis ball to Filip;
	move the reading glasses to the player;
	say "'Cool ball!' Filip hands you the glasses he found."

Instead of giving the reading glasses to Mr Novak:
	remove the reading glasses from play;
	move the shed key to the player;
	say "'Now I can see! Here is the key to my shed. Take whatever you need.'"

Repairing is an action applying to one thing. Understand "repair [something]" or "fix [something]" as repairing.

Check repairing:
	if the noun is not the bridge, say "There is nothing to repair there." instead;
	if the bridge is repaired, say "The bridge is already repaired." instead;
	if the player does not enclose the wooden plank, say "You need something to cover the gap." instead;

Carry out repairing:
	now the bridge is repaired;
	remove the wooden plank from play.

Report repairing:
	display the Figure of Fixed Bridge;
	play the Sound of Hammering;
	say "You place the plank over the gap in the bridge. It looks safe enough to walk on now."

Instead of going south from Forest Path when the bridge is broken:
	say "The bridge is broken. You would fall into the stream."

Rex is a male animal in Old Mill. Understand "dog" as Rex. Rex can be scared or calm. Rex is scared. Rex can be leashed or loose. Rex is loose. The description of Rex is "[if Rex is scared]Rex is scared and whimpering. He is looking at you with sad eyes.[otherwise]Rex is wagging his tail and looking at you with happy eyes.[end if]"

Instead of taking Rex:
	say "Rex is too big to carry."

Instead of giving the sausage to Rex:
	move the sausage to Rex;
	now Rex is calm;
	display the Figure of Happy Rex;
	play the Sound of Breathing;
	say "Rex happily takes the sausage and wags his tail. He is not scared anymore."

Leashing is an action applying to one thing. Understand "leash [something]" or "put leash on [something]" as leashing.

Check leashing:
	if the noun is not Rex, say "That does not need a leash." instead;
	if Rex is leashed, say "Rex is already on a leash." instead;
	if the player does not enclose the leash, say "You don't have the leash with you." instead;
	if Rex is scared, say "Rex backs away. He is too scared." instead;

Carry out leashing:
	now Rex is leashed;
	remove the leash from play;

Report leashing:
	say "You clip the leash to Rex's collar. Let's go home!"

Instead of putting the leash on Rex:
	try leashing Rex.

Every turn when Rex is leashed and the location of Rex is not the location of the player:
	move Rex to the location of the player;
	say "Rex follows you, wagging his tail."

When play begins:
	now the time of day is 5:00 PM;
	now the right hand status line is "[time of day]".

Every turn:
	increase the time of day by 1 minute;

Dusk is a scene. Dusk begins when the time of day is after 6:29 PM.

When Dusk begins:
	say "The sun is setting. The streets are getting quiet. You should hurry."

Nightfall is a scene. Nightfall begins when the time of day is after 6:59 PM.

When Nightfall begins:
	now the Yard is dark;
	now the Park is dark;
	now the Forest Path is dark;
	now Old Mill is dark;
	say "Night has fallen. You will need your flashlight outside."

Every turn:
	if the time of day is after 7:59 PM:
		display the Figure of Lost Rex;
		end the story saying "It's too late. Rex is lost for the night.";
	otherwise if the Rex is leashed and the player is in Home:
		if the time of day is before 7:00 PM:
			display the Figure of Home Safe;
			end the story finally saying "You brought Rex home before dark!";
		otherwise:
			display the Figure of Night Return;
			end the story finally saying "Rex is home safe, although it is already night."

Every turn when Filip does not carry the tennis ball and the remainder after dividing the turn count by 4 is 0:
	if the location of Filip is the Park:
		if the player can see Filip, say "Filip hops on his bicycle and rides off to the north.";
		move Filip to Maple Street;
	otherwise:
		if the player can see Filip, say "Filip turns his bicycle and rides off to the south.";
		move Filip to the Park;
	if the player can see Filip, say "Filip rides up on his bicycle."

Hinting is an action out of world applying to nothing.
Understand "hint" or "hints" as hinting.

Carry out hinting: 
	if the Rex is leashed:
		say "Take Rex home.";
	otherwise if the bridge is repaired:
		if Rex is scared:
			if the player encloses the sausage:
				say "Rex is scared. You can give him the sausage.";
			otherwise:
				say "Rex is scared. Food might calm him down. Ana may help.";
		otherwise:
			say "Rex is calm now. You need his leash.";
	otherwise if the player encloses the wooden plank:
		say "That plank could cover the gap in the bridge.";
	otherwise if the shed key is not off-stage:
		say "Mr Novak's shed is dark. Take a working flashlight.";
	otherwise if the reading glasses are not off-stage:
		say "Somebody can't see without those glasses.";
	otherwise if Ana trusts the player:
		if the tennis ball is off-stage:
			say "Something may be hiding in the bushes in your yard.";
		otherwise:
			say "Filip might swap the glasses for something fun.";
	otherwise if the loaf of bread is not off-stage:
		say "Mr Novak is waiting for his bread.";
	otherwise:
		say "Ana in the bakery might recognise Rex from a photo."

Asking for help is an action out of world applying to nothing.
Understand "help" or "manual" or "info" as asking for help.

Carry out asking for help:
	say "Move: n, s, e, w. Look: look, x [bracket]something[close bracket]. Items: take, drop, open, i. Other: hint, wait (z).";
	if the player encloses the dog photo:
		say "You can also: show [bracket]something[close bracket] to [bracket]someone[close bracket].";
	if the location is the Bakery or the location is Maple Street or the location is the Park:
		say "People: ask [bracket]someone[close bracket] about [bracket]something[close bracket], give [bracket]something[close bracket] to [bracket]someone[close bracket].";
	if the player is in Forest Path and the bridge is broken:
		say "Here you could try: repair bridge."

Figure of Happy Rex is the file "rex_sretan.jpg".
Figure of Fixed Bridge is the file "popravljeni_most.jpg".
Figure of Home Safe is the file "prije_mraka.jpg".
Figure of Night Return is the file "tokom_mraka.jpg".
Figure of Lost Rex is the file "nema_rexa.jpg".
Figure of Broken Bridge is the file "polomljen_most.jpg".
Figure of Park is the file "park.jpg".
Figure of Old Mill is the file "mlin.jpg".
Figure of Bakery is the file "pekara.jpg".
Figure of Shed is the file "spremiste.jpg".
Sound of Barking is the file "lavez.aiff".
Sound of Breathing is the file "rex_disanje.aiff".
Sound of Hammering is the file "cekic.aiff".