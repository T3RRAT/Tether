extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# I want flashing to be a mechanic like deadseat but is that a good idea?. I mean its just copying but this time flashing only deals with a single monster is that how i want to do things?
# cuz like. hmm. i had the idea of rotating the vechal but that seems like, cheap and i feel like it would be frusterating to play
# idea for now: Tether will always have 100% power but if its getting drained without you dipping into that power, mites are attacking
# you then will need use your systems power or samples collection power to overcharge the tether to get rid of mites
# The tether otherwise will always have 100% power which you can draw from to charge other parts of the ship


# How do I go about making the death screen? cuz if i change scenes it doesnt save progress no?
# and copy and pasting stuff will not do wonders to the file size and stuff right?
# tho i could just do that and run with it and fix it later on
# but fixing might be really freaking problematic later on. I cant imagine wanting to go back through my awful stuff optimizing things
# what else tho. maybe I can pause the game when die? and then somehow reset the level progress?
# I would need to create a function probably.
# would need to reset power, samples collected, monster timers, aggro, etc. 
# Would death screens be just like that pause screen i worked on in my attempted at second jame gam?
# it could work out. I just need to yoink or remember how that code worked
# I would darken the entire screen and have the image overlay?
# and then the death info would appear as well as the uhhh. the like restart night button. 
# How to set up homescreen then to have like, the continue night.





# TODO LIST
# Scroll button lerping thing (not this time)
# Some of the Settings Panel settings being functional
# Get the pausing to work in game
# Second Monster
# First Monster
# Jumpscare
# Death Screen
# Audio
# Win condition



# Things to do
# Mites functionality (constantly draining tether power till 0. make tether abd mites model first)
# Power Tab Ship UI (Connecting and updating, also diff texture for where power is going and coming)
# Tab3 (communications panel, closing door, ship status, radar, its basically will be the repair panel from fnaf 3)
# Door functionality (FINISHED) (FR NOW) (At least the comp)
# Start Screen (All buttons, lighting)
# Death Screen (Polish basically. also change fonts)
# Music (Bandlab training arc coming up. or learn lmss)
# Computer Polish (bgs, sounds, highlights, assets)
# Sound Effects (background sfx, pulse, monster attacks, radar)
	# RN do the tutorial sound design stuff
	# we need 
# Lighting (inside ship, flickering, screens)
# Reworked Flash System (csg testing place) (still need work)
# 
# Text Subtitles Implimentation
# 
# Stand Up and walking section (maybe just a click and move section)
# we are doing a click and move section


# Things Done In Devlog
# 


# Convo 1:
	# Uhhh Hi yup sorry about this but we are going to have to mkae this message snappy.
	# okay so you may be forgetting some things, some things just not coming to mind right now
	# Well thats mostly just a side effect with where you are at the moment.
	# oh yeah, uh im andrew, an enginneer friend of yours and
	# we are both apart of a crew sent into space to investigate a void. yknow, 
	# like those places in space that are completely empty
	# sorry i dont really know how much you forgot.
	# weird thing but whenever you enter a void it seems that you lose your memories
	# dont worry, it seems temporary, you should be gaining back your memories eventually, just while you are in there
	# we need you to just onverse and collect some samples
	# You may be wondering why we are investigating the loneiest place in the universe but that will have to be
	# explained at another time as I am currently running late to something
	# before I go i should explain some things, uhh i believe you can pull down the computer
	# and it should just turn on. If you are on the power tab you can click that little button labeled Power Status
	# if you see a lot of numbers, dont be concerned, everything is working, if anything is running low then 
	# you can right click on the tether power and left click on any other power moduale, you can press and hold
	# transfer power and it should be good for a little while. i htink thats all you need to know for now
	# so im going to be off. just collect around 100 samples and we will pull you out to take a look

# Convo 1 Redo
	# Hello, uh hows life in the mini vessel. 
	# sorry iw ould have liked to give you a better rundown on how the ship works but this message will have to do
	# As you know this ship is meant to go and scout the void, collect samples, well if there is anything to collect
	# Uhh. looking at the model here you can uh. just filp down the computer and you can just click on
	# that power status button. if you see your power draining don't worry, that just means the systems are working.
	# if you right click tether power, you can set it as power origin
	# 
