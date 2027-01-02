extends TextureRect

var drop_Down_Menu_Active = false
var mitesActive = false

@onready var p_drain_Timer = $"Power Drain Timer"
@onready var uiCount_Timer = $"UI Timer"

@onready var inner_Menu = $"Drop Down/Inner Menu"
@onready var computer = $"../.."
@onready var dropDown_Button = $"Drop Down"

@onready var systems_Power = $"Drop Down/Inner Menu/SystemsL"
@onready var systems_Pr = $"Drop Down/Inner Menu/SystemsL/SystemsR"
@onready var systems_Power_Textbox = $"Drop Down/Inner Menu/SystemsL/Systems Textbox"
@onready var percent_overlay_systems = $"Drop Down/Inner Menu/SystemsL/Panel/ColorRect"

@onready var security_Power = $"Drop Down/Inner Menu/SecurityL"
@onready var security_Pr = $"Drop Down/Inner Menu/SecurityL/SecurityR"
@onready var security_Power_Textbox = $"Drop Down/Inner Menu/SecurityL/Security Textbox"
@onready var percent_overlay_security = $"Drop Down/Inner Menu/SecurityL/Panel/ColorRect"


@onready var communications_Power = $"Drop Down/Inner Menu/CommsL"
@onready var communications_Pr = $"Drop Down/Inner Menu/CommsL/CommsR"
@onready var comms_Power_Textbox = $"Drop Down/Inner Menu/CommsL/Comms Textbox"
@onready var percent_overlay_comms = $"Drop Down/Inner Menu/CommsL/Panel/ColorRect"

@onready var collection_Power = $"Drop Down/Inner Menu/CollectionL"
@onready var collection_Pr = $"Drop Down/Inner Menu/Collection/CollectionR"
@onready var collect_Power_Textbox = $"Drop Down/Inner Menu/CollectionL/Collection Text"
@onready var percent_overlay_collect = $"Drop Down/Inner Menu/CollectionL/Panel/ColorRect"

@onready var tether_Power = $"Drop Down/Inner Menu/Tether Left"
@onready var tether_Pr = $"Drop Down/Inner Menu/Tether Left/Tether Right"
@onready var tether_Text = $"Drop Down/Inner Menu/Tether Left/TetherText"
@onready var percent_overlay_tether = $"Drop Down/Inner Menu/Tether Left/Panel/ColorRect"

@onready var transfer_Button = $"Drop Down/Inner Menu/Transfer Power"

@onready var wireOrg = $"Drop Down/WireOrigin"
@onready var wire = $"Drop Down/WireOrigin/Wire"
@onready var backShip = $"Ship Side Sprite/WireBackShip"

var transferLerpPos
var tetherLerpPos
var systemsLerpPos
var collectionLerpPos
var securityLerpPos
var commsLerpPos

var transferOrigin
var tetherOrigin
var systemsOrigin
var collectionOrigin
var securityOrigin
var commsOrigin


var wireOrgPos
var wireLerpPos


var powerDrainMultipler = 1
var powerDrainSpeed = 0.6

var tetherDrainMultipler = 10

var flashPowerDrain = 1

var charging = false
var hasPower = true

var charging_Org_Button_Text = null
var chargingOrigin = null

var charging_Des_Button_Text = null
var chargingDestination = null
# Charge destination/origin based on #. 0 = tether, 1 = system, 2 = collection, 3 = security, 4 = comms

var hoveringOver = null
var hovering = false

var samplesCollected = 0
var power_to_sample_ratio # look inside of the _ready() function
var current_sample_power_consumed = 0
signal all_samples

var tetherPower = 100
var systemsPower = 100
var securityPower = 100
var communicationsPower = 100
var collectionPower = 100

var tetherOverlayPos
var systemsOverlaySize
var securityOverlaySize
var commsOverlaySize
var collectOverlaySize

var activeSelection = null



var uiCounter = 0

var dropDownOffPos = null
var dropDownOnPos = null
var dropDownOffSize = null
var dropDownOnSize = null

var trans = Color(1,1,1,0)
var notTrans = Color(1,1,1,1)

var normFontColour = Color("dfdfdf")
var originFontColour = Color("c45100")
var destinFontColour = Color("4664ff")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	disable_Or_Enable_All()
	
	dropDownOnPos = dropDown_Button.position
	dropDownOffPos = dropDown_Button.position + Vector2(0, 100)
	
	dropDownOnSize = dropDown_Button.size
	dropDownOffSize = Vector2(304, 58)
	
	wireOrgPos = wireOrg.position
	wireLerpPos = wireOrg.position - Vector2(58,0)
	
	
	p_drain_Timer.wait_time = powerDrainSpeed
	
	
	systemsLerpPos = systems_Power.position
	collectionLerpPos = collection_Power.position
	securityLerpPos = security_Power.position
	commsLerpPos = communications_Power.position
	tetherLerpPos = tether_Power.position
	transferLerpPos = transfer_Button.position
	
	systemsOrigin = systems_Power.position - Vector2(0, 36)
	collectionOrigin = collection_Power.position - Vector2(0, 36*2)
	securityOrigin = security_Power.position - Vector2(0, 36*3)
	commsOrigin = communications_Power.position - Vector2(0, 36*4)
	tetherOrigin = tether_Power.position - Vector2(69, 0)
	transferOrigin = transfer_Button.position - Vector2(117, 0)
	
	
	
	inner_Menu.modulate = trans
	
	
	
	systems_Power.position = systemsOrigin
	collection_Power.position = collectionOrigin
	security_Power.position = securityOrigin
	communications_Power.position = commsOrigin
	
	
	
	match Info.expedition:
		0:
			power_to_sample_ratio = 1
			p_drain_Timer.wait_time = 1
		1:
			power_to_sample_ratio = 1
			p_drain_Timer.wait_time = 1
		2:
			power_to_sample_ratio = 1.5
			p_drain_Timer.wait_time = 0.8
		3:
			power_to_sample_ratio = 1.5
			p_drain_Timer.wait_time = 0.7
		4:
			power_to_sample_ratio = 2
			p_drain_Timer.wait_time = 0.6
		5:
			power_to_sample_ratio = 1
			p_drain_Timer.wait_time = 1 
	
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
# wait a second I can use emojis? 👍😘😘👌😊😊😂🤣❤️😍😒🙌👌🤷‍♀️🤦‍♀️😉😉😎🤷‍♀️🤷‍♀️🤦‍♀️🤦‍♀️💖💖😜😜😢😢
func _process(delta: float) -> void:
	
	# Power Overlays
	systemsOverlaySize = Vector2(systems_Power.size.x * (systemsPower / 100), systems_Power.size.y)
	percent_overlay_systems.size = systemsOverlaySize
	percent_overlay_systems.position = Vector2(0, 0)
	
	securityOverlaySize = Vector2(security_Power.size.x * (securityPower / 100), security_Power.size.y)
	percent_overlay_security.size = securityOverlaySize
	percent_overlay_security.position = Vector2(0, 0)
	
	commsOverlaySize = Vector2(communications_Power.size.x * (communicationsPower / 100), communications_Power.size.y)
	percent_overlay_comms.size = commsOverlaySize
	percent_overlay_comms.position = Vector2(0, 0)
	
	collectOverlaySize = Vector2(collection_Power.size.x * (collectionPower / 100), 36)
	percent_overlay_collect.size = collectOverlaySize
	percent_overlay_collect.position = Vector2(0, 0)
	
	# fix this later i just cant rn (i cna rn) (nvm) (reworked!)
	if tetherPower <= 30:
		var value = (30 - tetherPower) / 15
		percent_overlay_tether.modulate = lerp(Color(1.0,0,0,0), Color(1,0,0,0.8 * value), 1)
	else:
		percent_overlay_tether.modulate = Color(1,0,0,0)
	
	
	
	
	
	
	#wire.look_at(backShip.position)
	wire.look_at(backShip.global_position)
	
	
	
	# Power of each individual system
	systems_Power_Textbox.text = ("Systems : %d" % round(systemsPower))
	collect_Power_Textbox.text = ("Collect : %d" % round(collectionPower))
	security_Power_Textbox.text = ("Security: %d" % round(securityPower))
	comms_Power_Textbox.text = ("Comms   : %d" % round(communicationsPower))
	if tetherPower < 0:
		tether_Text.text = str(0.0)
	else:
		tether_Text.text = str(snapped(tetherPower, 0.1))
	if tetherPower == 100.1:
		tetherPower = 100.0
	
	
	
	# Scales button that is being hovered on. Else will just lerp them to 1,1 scale
	if true:
		systems_Power.scale = lerp(systems_Power.scale, Vector2(1,1), delta * 7)
		collection_Power.scale = lerp(collection_Power.scale, Vector2(1,1), delta * 7)
		security_Power.scale = lerp(security_Power.scale, Vector2(1,1), delta * 7)
		communications_Power.scale = lerp(communications_Power.scale, Vector2(1,1), delta * 7)
		tether_Power.scale = lerp(tether_Power.scale, Vector2(1,1), delta * 7)
	if hovering == true:
		hoveringOver.scale = lerp(hoveringOver.scale, Vector2(1.1,1.1), delta * 7)
	if charging == false:
		transfer_Button.scale = lerp(transfer_Button.scale, Vector2(1,1), delta * 7)
	
	
	
	
	
	# Colour if any item is selected as origin or destination
	# need to rework with text overlay stuff
	if chargingOrigin != null:
		charging_Org_Button_Text.add_theme_color_override("default_color", originFontColour)
	if chargingDestination != null:
		charging_Des_Button_Text.add_theme_color_override("default_color", destinFontColour)
	
	# If the Drop down menu is active, visibility will be turned on and begin lerping
	if drop_Down_Menu_Active == true:
		#systems_Power.position = lerp(sysystems_Power.position, systemsLerpPos)
		dropDown_Button.position = lerp(dropDown_Button.position, dropDownOnPos, delta * 5)
		dropDown_Button.size = lerp(dropDown_Button.size, dropDownOnSize, delta * 5)
		inner_Menu.modulate = notTrans
		
		wireOrg.position = lerp(wireOrg.position, wireOrgPos, delta * 5)
		
		if uiCounter == 0:
			systems_Power.position = lerp(systems_Power.position, systemsLerpPos, delta * 5)
			
			systems_Power.modulate = lerp(systems_Power.modulate, notTrans, delta * 5)
		elif uiCounter <= 1:
			systems_Power.position = lerp(systems_Power.position, systemsLerpPos, delta * 5)
			collection_Power.position = lerp(collection_Power.position, collectionLerpPos, delta * 5)
			
			systems_Power.modulate = lerp(systems_Power.modulate, notTrans, delta * 5)
			collection_Power.modulate = lerp(collection_Power.modulate, notTrans, delta * 5)
		elif uiCounter <= 2:
			systems_Power.position = lerp(systems_Power.position, systemsLerpPos, delta * 5)
			collection_Power.position = lerp(collection_Power.position, collectionLerpPos, delta * 5)
			security_Power.position = lerp(security_Power.position, securityLerpPos, delta * 5)
			
			systems_Power.modulate = lerp(systems_Power.modulate, notTrans, delta * 5)
			collection_Power.modulate = lerp(collection_Power.modulate, notTrans, delta * 5)
			security_Power.modulate = lerp(security_Power.modulate, notTrans, delta * 5)
		elif uiCounter <= 3:
			systems_Power.position = lerp(systems_Power.position, systemsLerpPos, delta * 5)
			collection_Power.position = lerp(collection_Power.position, collectionLerpPos, delta * 5)
			security_Power.position = lerp(security_Power.position, securityLerpPos, delta * 5)
			communications_Power.position = lerp(communications_Power.position, commsLerpPos, delta * 5)
			tether_Power.position = lerp(tether_Power.position, tetherLerpPos, delta * 5)
			
			systems_Power.modulate = lerp(systems_Power.modulate, notTrans, delta * 5)
			collection_Power.modulate = lerp(collection_Power.modulate, notTrans, delta * 5)
			security_Power.modulate = lerp(security_Power.modulate, notTrans, delta * 5)
			communications_Power.modulate = lerp(communications_Power.modulate, notTrans, delta * 5)
			tether_Power.modulate = lerp(tether_Power.modulate, notTrans, delta * 5)
		elif uiCounter <= 4:
			systems_Power.position = lerp(systems_Power.position, systemsLerpPos, delta * 5)
			collection_Power.position = lerp(collection_Power.position, collectionLerpPos, delta * 5)
			security_Power.position = lerp(security_Power.position, securityLerpPos, delta * 5)
			communications_Power.position = lerp(communications_Power.position, commsLerpPos, delta * 5)
			tether_Power.position = lerp(tether_Power.position, tetherLerpPos, delta * 5)
			transfer_Button.position = lerp(transfer_Button.position, transferLerpPos, delta * 5)
			
			systems_Power.modulate = lerp(systems_Power.modulate, notTrans, delta * 5)
			collection_Power.modulate = lerp(collection_Power.modulate, notTrans, delta * 5)
			security_Power.modulate = lerp(security_Power.modulate, notTrans, delta * 5)
			communications_Power.modulate = lerp(communications_Power.modulate, notTrans, delta * 5)
			tether_Power.modulate = lerp(tether_Power.modulate, notTrans, delta * 5)
			transfer_Button.modulate = lerp(transfer_Button.modulate, notTrans, delta * 5)
		
	elif drop_Down_Menu_Active == false:
		
		dropDown_Button.position = lerp(dropDown_Button.position, dropDownOffPos, delta * 5)
		dropDown_Button.size = lerp(dropDown_Button.size, dropDownOffSize, delta * 5)
		
		wireOrg.position = lerp(wireOrg.position, wireLerpPos, delta * 5)
		# Vector2(304, 58)
		if uiCounter == 4:
			systems_Power.position = lerp(systems_Power.position, systemsOrigin, delta * 5)
			collection_Power.position = lerp(collection_Power.position, collectionOrigin, delta * 5)
			security_Power.position = lerp(security_Power.position, securityOrigin, delta * 5)
			communications_Power.position = lerp(communications_Power.position, commsOrigin, delta * 5)
			tether_Power.position = lerp(tether_Power.position, tetherOrigin, delta * 5)
			transfer_Button.position = lerp(transfer_Button.position, transferOrigin, delta * 5)
			inner_Menu.modulate = trans
			
			systems_Power.modulate = lerp(systems_Power.modulate, trans, delta * 5)
			collection_Power.modulate = lerp(collection_Power.modulate, trans, delta * 5)
			security_Power.modulate = lerp(security_Power.modulate, trans, delta * 5)
			communications_Power.modulate = lerp(communications_Power.modulate, trans, delta * 5)
			tether_Power.modulate = lerp(tether_Power.modulate, trans, delta * 5)
			transfer_Button.modulate = lerp(transfer_Button.modulate, trans, delta * 5)
			
		elif uiCounter == 3:
			collection_Power.position = lerp(collection_Power.position, collectionOrigin, delta * 5)
			security_Power.position = lerp(security_Power.position, securityOrigin, delta * 5)
			communications_Power.position = lerp(communications_Power.position, commsOrigin, delta * 5)
			tether_Power.position = lerp(tether_Power.position, tetherOrigin, delta * 5)
			transfer_Button.position = lerp(transfer_Button.position, transferOrigin, delta * 5)
			
			collection_Power.modulate = lerp(collection_Power.modulate, trans, delta * 5)
			security_Power.modulate = lerp(security_Power.modulate, trans, delta * 5)
			communications_Power.modulate = lerp(communications_Power.modulate, trans, delta * 5)
			tether_Power.modulate = lerp(tether_Power.modulate, trans, delta * 5)
			transfer_Button.modulate = lerp(transfer_Button.modulate, trans, delta * 5)
		elif uiCounter == 2:
			security_Power.position = lerp(security_Power.position, securityOrigin, delta * 5)
			communications_Power.position = lerp(communications_Power.position, commsOrigin, delta * 5)
			tether_Power.position = lerp(tether_Power.position, tetherOrigin, delta * 5)
			transfer_Button.position = lerp(transfer_Button.position, transferOrigin, delta * 5)
			
			security_Power.modulate = lerp(security_Power.modulate, trans, delta * 5)
			communications_Power.modulate = lerp(communications_Power.modulate, trans, delta * 5)
			tether_Power.modulate = lerp(tether_Power.modulate, trans, delta * 5)
			transfer_Button.modulate = lerp(transfer_Button.modulate, trans, delta * 5)
		elif uiCounter == 1:
			communications_Power.position = lerp(communications_Power.position, commsOrigin, delta * 5)
			tether_Power.position = lerp(tether_Power.position, tetherOrigin, delta * 5)
			transfer_Button.position = lerp(transfer_Button.position, transferOrigin, delta * 5)
			
			communications_Power.modulate = lerp(communications_Power.modulate, trans, delta * 5)
			tether_Power.modulate = lerp(tether_Power.modulate, trans, delta * 5)
			transfer_Button.modulate = lerp(transfer_Button.modulate, trans, delta * 5)
		elif uiCounter == 0:
			transfer_Button.position = lerp(transfer_Button.position, transferOrigin, delta * 5)
			
			transfer_Button.modulate = lerp(transfer_Button.modulate, trans, delta * 5)
	
	
	# Game checks if we are charging, if so we check destination and origin to subtract and add power
	if charging == true:
		if chargingDestination == "systems" && hasPower == true:
			systemsPower += 0.2
		elif chargingDestination == "collection" && hasPower == true:
			collectionPower += 0.2
		elif chargingDestination == "security" && hasPower == true:
			securityPower += 0.2
		elif chargingDestination == "comms" && hasPower == true:
			communicationsPower += 0.2
		elif chargingDestination == "tether" && hasPower == true:
			tetherPower += 0.2
		
		# as long as power is above 0, we subtract, else we do nothing and say that we dont have power though var
		if chargingOrigin == "systems" && systemsPower >= 0:
			systemsPower -= 0.2
			hasPower = true
		elif chargingOrigin == "collection" && collectionPower >= 0:
			collectionPower -= 0.2
			hasPower = true
		elif chargingOrigin == "security" && securityPower >=0:
			securityPower -= 0.2
			hasPower = true
		elif chargingOrigin == "comms" && communicationsPower >= 0:
			communicationsPower -= 0.2
			hasPower = true
		elif chargingOrigin == "tether" && tetherPower >= 0:
			tetherPower -= 0.2
			hasPower = true
		else:
			hasPower = false
		


# Custom Functions

# Location is a string for reading sake. 
func power_Destination_Change(location):
	
	
	match location:
		"systems":
			if charging_Des_Button_Text:
				charging_Des_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Des_Button_Text = null
			
			chargingDestination = "systems"
			charging_Des_Button_Text = systems_Power_Textbox
		"collection":
			if charging_Des_Button_Text:
				charging_Des_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Des_Button_Text = null
			
			chargingDestination = "collection"
			charging_Des_Button_Text = collect_Power_Textbox
		"security":
			if charging_Des_Button_Text:
				charging_Des_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Des_Button_Text = null
			
			chargingDestination = "security"
			charging_Des_Button_Text = security_Power_Textbox
		"comms":
			if charging_Des_Button_Text:
				charging_Des_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Des_Button_Text = null
			
			chargingDestination = "comms"
			charging_Des_Button_Text = comms_Power_Textbox
		"tether":
			if charging_Des_Button_Text:
				charging_Des_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Des_Button_Text = null
			
			chargingDestination = "tether"
			charging_Des_Button_Text = tether_Power
			print("stuff????")
	pass

func power_Origin_Change(location):
	
	
	match location:
		"systems":
			if charging_Org_Button_Text:
				charging_Org_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Org_Button_Text = null
			
			chargingOrigin = "systems"
			charging_Org_Button_Text = systems_Power_Textbox
		"collection":
			if charging_Org_Button_Text:
				charging_Org_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Org_Button_Text = null
			
			chargingOrigin = "collection"
			charging_Org_Button_Text = collect_Power_Textbox
		"security":
			if charging_Org_Button_Text:
				charging_Org_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Org_Button_Text = null
			
			chargingOrigin = "security"
			charging_Org_Button_Text = security_Power_Textbox
		"comms":
			if charging_Org_Button_Text:
				charging_Org_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Org_Button_Text = null
			
			chargingOrigin = "comms"
			charging_Org_Button_Text = comms_Power_Textbox
		"tether":
			if charging_Org_Button_Text:
				charging_Org_Button_Text.add_theme_color_override("default_color", normFontColour)
			charging_Org_Button_Text = null
			
			chargingOrigin = "tether"
			charging_Org_Button_Text = tether_Text
	pass

func change_Lerp_Positions():
	# Changes lerp position
	inner_Menu.self_modulate = notTrans
	await get_tree().create_timer(0.1)
	
	
	pass

func disable_Or_Enable_All():
	if systems_Power.disabled == false:
		systems_Power.disabled = true
		collection_Power.disabled = true
		security_Power.disabled = true
		communications_Power.disabled = true
		tether_Power.disabled = true
		transfer_Button.disabled = true
		
		systems_Power.mouse_filter = MOUSE_FILTER_IGNORE
		collection_Power.mouse_filter = MOUSE_FILTER_IGNORE
		security_Power.mouse_filter = MOUSE_FILTER_IGNORE
		communications_Power.mouse_filter = MOUSE_FILTER_IGNORE
		tether_Power.mouse_filter = MOUSE_FILTER_IGNORE
		transfer_Button.mouse_filter = MOUSE_FILTER_IGNORE
		
	elif systems_Power.disabled == true:
		systems_Power.disabled = false
		collection_Power.disabled = false
		security_Power.disabled = false
		communications_Power.disabled = false
		tether_Power.disabled = false
		transfer_Button.disabled = false
		
		systems_Power.mouse_filter = MOUSE_FILTER_STOP
		collection_Power.mouse_filter = MOUSE_FILTER_STOP
		security_Power.mouse_filter = MOUSE_FILTER_STOP
		communications_Power.mouse_filter = MOUSE_FILTER_STOP
		tether_Power.mouse_filter = MOUSE_FILTER_STOP
		transfer_Button.mouse_filter = MOUSE_FILTER_STOP

# Functions Called by other scenes
func mites_Activity_Changed():
	mitesActive = !mitesActive
	print(mitesActive)

func return_Ship_Position_Numeric():
	pass




# Auto Functions
func _on_drop_down_pressed() -> void:
	# holy shit am i genius? this is like, better than 2 if statements
	uiCounter = 0
	uiCount_Timer.start()
	drop_Down_Menu_Active  = !drop_Down_Menu_Active
	disable_Or_Enable_All()
	print("pressed the button")
	pass # Replace with function body.


func _on_power_drain_timer_timeout() -> void:
	
	if computer.call("check_if_tut_true") == false:
		if systemsPower <= 100 && systemsPower > 0:
			systemsPower -= 0.1
		elif systemsPower > 100:
			systemsPower -= 0.2
		
		if collectionPower <= 100 && collectionPower > 0:
			collectionPower -= 0.5
			current_sample_power_consumed += 0.5
		elif collectionPower > 100:
			collectionPower -= 1
			current_sample_power_consumed += 1
		if current_sample_power_consumed >= power_to_sample_ratio:
			current_sample_power_consumed -= power_to_sample_ratio
			samplesCollected += 1
			print(samplesCollected)
			if samplesCollected >= Info.needed_samples / 2 && Info.expedition_portion == 0:
				Info.expedition_portion = 1
				print("p2")
			if samplesCollected >= Info.needed_samples:
				all_samples.emit()
				print("emission")
		
		
		if securityPower <= 100 && securityPower > 0:
			securityPower -= 0.1
		elif securityPower > 100:
			securityPower -= 0.2
		
		if communicationsPower <= 100 && communicationsPower > 0:
			communicationsPower -= 0.1
		elif communicationsPower > 100:
			communicationsPower -= 0.2
	
	#tetherPower -= 0.1 * powerDrainMultipler
	
	


func _on_power_charge_timer_timeout() -> void:
	if charging == true:
		#chargingDestination += 0.2 * tetherDrainMultipler
		#chargingOrigin -= 0.2 * tetherDrainMultipler
		pass
		#match chargingDestination:
			#tetherPower:
				## Tether
				#chargingDestination += 0.2 * tetherDrainMultipler
				#chargingOrigin -= 0.2 * tetherDrainMultipler
			#systemsPower:
				## Systems
				##tetherPower -= 0.2 * tetherDrainMultipler
				##activeSelection -= 0.2 * tetherDrainMultipler
				#chargingDestination += 0.2
				#chargingOrigin -= 0.2
			#collectionPower:
				## Collection
				#chargingDestination += 0.2
				#chargingOrigin -= 0.2
			#securityPower:
				## Security
				#chargingDestination += 0.2
				#chargingOrigin -= 0.2
			#communicationsPower:
				## Comms
				#chargingDestination += 0.2
				#chargingOrigin -= 0.2
				#print(charging_Des_Button)



# Left Click Buttons (Destination)
func _on_systems_pressed() -> void:
	power_Destination_Change("systems")
func _on_collection_pressed() -> void:
	power_Destination_Change("collection")
func _on_security_pressed() -> void:
	power_Destination_Change("security")
func _on_communications_pressed() -> void:
	power_Destination_Change("comms")
func _on_tether_power_pressed() -> void:
	power_Destination_Change("tether")

# Transfer buttons
func _on_transfer_power_button_down() -> void:
	charging = true
	print("pressed down")
func _on_transfer_power_button_up() -> void:
	charging = false
	print("released")

# Right Click Buttons (Origin)
func _on_systems_r_pressed() -> void:
	power_Origin_Change("systems")
func _on_collection_r_pressed() -> void:
	power_Origin_Change("collection")
func _on_security_r_pressed() -> void:
	power_Origin_Change("security")
func _on_comms_r_pressed() -> void:
	power_Origin_Change("comms")
func _on_tether_right_pressed() -> void:
	power_Origin_Change("tether")


func _on_tether_p_drain_timeout() -> void:
	
	
	
	if tetherPower == 100:
		pass
	elif tetherPower < 100 && charging == false:
		tetherPower += 0.1
	elif tetherPower > 100 && charging == false:
		tetherPower -= 0.2
	
	
	
	pass # Replace with function body.


func _on_ui_timer_timeout() -> void:
	if uiCounter < 4:
		uiCounter += 1
	else:
		uiCount_Timer.stop()
	print(uiCounter)
	pass # Replace with function body.


func _on_systems_l_mouse_entered() -> void:
	hovering = true
	hoveringOver = systems_Power
	pass # Replace with function body.
func _on_systems_l_mouse_exited() -> void:
	hovering = false
	hoveringOver = null
	pass # Replace with function body.
func _on_collection_l_mouse_entered() -> void:
	hovering = true
	hoveringOver = collection_Power
	pass # Replace with function body.
func _on_collection_l_mouse_exited() -> void:
	hovering = false
	hoveringOver = null
	pass # Replace with function body.
func _on_security_l_mouse_entered() -> void:
	hovering = true
	hoveringOver = security_Power
	pass # Replace with function body.
func _on_security_l_mouse_exited() -> void:
	hovering = false
	hoveringOver = null
	pass # Replace with function body.
func _on_comms_l_mouse_entered() -> void:
	hovering = true
	hoveringOver = communications_Power
	pass # Replace with function body.
func _on_comms_l_mouse_exited() -> void:
	hovering = false
	hoveringOver = null
	pass # Replace with function body.
func _on_tether_left_mouse_entered() -> void:
	hovering = true
	hoveringOver = tether_Power
	pass # Replace with function body.
func _on_tether_left_mouse_exited() -> void:
	hovering = false
	hoveringOver = null
	pass # Replace with function body.
func _on_transfer_power_mouse_entered() -> void:
	hovering = true
	hoveringOver = transfer_Button
	pass # Replace with function body.
func _on_transfer_power_mouse_exited() -> void:
	hovering = false
	hoveringOver = null
	pass # Replace with function body.
