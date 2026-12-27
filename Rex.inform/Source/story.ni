"Where is Rex" by Luka Segovic

Release along with an interpreter.
Release along with a website.
Release along with the introductory booklet.

When play begins:
	say "It is late afternoon. You come home and find the garden gate wide open. Rex is gone! You have to find him before dark."

Home is a room. The description is "Your cosy home. Rex's empty basket is by the wall, next to an old drawer. The yard is to the south."

The Yard is south of Home. The description is "A small garden with thick bushes. The gate to Maple Street is wide open to the south. Your house is to the north."

Maple Street is south of the Yard. The description is "A quiet street lined with old maples. You can see the bakery to the west, your neighbour's shed to the east and the park to the south. Your yard is to the north."

The Bakery is west of Maple Street. The description is "The warm smell of fresh bread fills the air. The street is back to the east."

The Shed is east of Maple Street. The description is "Mr. Novak's old shed, full of tools and dust. The street is back to the west."

The Park is south of Maple Street. The description is "Tall trees, a few benches and a bicycle track. Maple Street is to the north and a forest path leads south."

Forest Path is south of the Park. The description is "A narrow path between dark trees. A small wooden bridge crosses a stream to the south. The park is to the north."

Old Mill is south of Forest Path. The description is "An abandoned mill with a broken wheel. The path back is to the north."

The carrying capacity of the player is 3.

The backpack is a player's holdall in Home. It is wearable. The description is "Your old backpack. There is plenty of room inside."

After taking the backpack for the first time:
    now the player wears the backpack;
    say "You put on your backpack. Now your hands are free for other things."

The drawer is in Home. It is a closed and openable container. It is scenery. The description is "An old wooden drawer. Who knows what's inside?"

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

A leash is in the Yard. The description is "Rex's red leash."

Some bushes are in the Yard. They are scenery. Understand "bush" as the bushes. The description is "Thick green bushes."

The tennis ball is a thing. The description is "Rex's favourite ball, a bit chewed."

Instead of examining or searching the bushes when the tennis ball is off-stage:
	move the tennis ball to the Yard;
	say "You push the branches aside and find Rex's tennis ball!"
