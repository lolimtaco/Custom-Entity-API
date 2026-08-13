#name of the AJ model, also the namespace for this custom entity in the datapack
data modify entity @s data.model set value "TEMPLATE"
#tag that the core AI entity has
data modify entity @s data.core set value "TEMPLATE_core"
#entity type, which is also the namespace in the datapack
data modify entity @s data.type set value "boss"
#datapack path
data modify entity @s data.path set value "boss/TEMPLATE"

#id of the bossbar to modify
data modify entity @s data.bossbar.id set value "TEMPLATE"
#name of the bossbar
data modify entity @s data.bossbar.name set value "TEMPLATE BOSS BAR"
#bossbar color
data modify entity @s data.bossbar.color set value "blue"
#bossbar max
data modify entity @s data.bossbar.max set value 300
#update bossbar
function ceapi:global/bossbar/edit with entity @s data.bossbar

#length of music in ticks
data modify entity @s data.music.max set value 500
#name of the music for /playsound
data modify entity @s data.music.sound set value "sfx.boss.TEMPLATE.phase2"
#name of the idle sfx for /playsound
data modify entity @s data.idle_sound set value "sfx.boss.TEMPLATE.idle"

#idle animation to play
data modify entity @s data.movement.idle set value "idle"
#walk animation to play
data modify entity @s data.movement.walk set value "walk"

#integer of which phase we are now in
data modify entity @s data.phase.current set value 2
#what this boss's max phase is, which basically tells the code when to actually kill the boss if it has onDeath phase transitions
data modify entity @s data.phase.max set value 2
#when to transition to the next phase. accepted values: "5of6", "4of6", "3of6", "2of6", "1of6", "0of6"
data modify entity @s data.phase.transition_type set value "0of6"

#range (spherical) to use close range attacks
data modify entity @s data.attacks.range_close set value 6
#range (spherical) to use far range attacks
data modify entity @s data.attacks.range_far set value 12
#mid-range is from close-far

#which attacks should not disable movement
data modify entity @s data.attacks.walking set value [99,99]

#which attacks can be used at range close
data modify entity @s data.attacks.close set value [1,1,2,4,4,4,6,5,5,7,7,7]
#which attacks can be used at range mid
data modify entity @s data.attacks.mid set value [2,3,5,6,4,4,7,7]
#which attacks can be used at range far
data modify entity @s data.attacks.far set value [3,5,6,7,7,7]

#odds to 1 to trigger attack at range close
data modify entity @s data.attacks.oddsto1_close set value 50
#odds to 1 to trigger attack at range mid
data modify entity @s data.attacks.oddsto1_mid set value 50
#odds to 1 to trigger attack at range far
data modify entity @s data.attacks.oddsto1_far set value 50

#EVERYTHING BELOW THIS POINT IS REQUIRED IN EVERY PHASEXDATA FILE!
#DO NOT CHANGE ANYTHING BELOW
#DO NOT CHANGE ANYTHING BELOW
#DO NOT CHANGE ANYTHING BELOW

#extra bossbar info
function ceapi:global/bossbar/sections/get

#movement
data modify entity @s data.movement.model set from entity @s data.model
#movement
data modify entity @s data.movement.ModelUUID set from entity @s data.ModelUUID

#phase
data modify entity @s data.phase.model set from entity @s data.model
#phase
data modify entity @s data.phase.ModelUUID set from entity @s data.ModelUUID

#onhurt
data modify entity @s data.onhurt.model set from entity @s data.model
#onhurt
data modify entity @s data.onhurt.ModelUUID set from entity @s data.ModelUUID

#attacks
data modify entity @s data.attacks.model set from entity @s data.model
#attacks
data modify entity @s data.attacks.ModelUUID set from entity @s data.ModelUUID
#attacks
data modify entity @s data.attacks.EntityUUID set from entity @s data.EntityUUID

#attack amount info
execute store result entity @s data.attacks.close_amount int 1 run data get entity @s data.attacks.close
execute store result entity @s data.attacks.mid_amount int 1 run data get entity @s data.attacks.mid
execute store result entity @s data.attacks.far_amount int 1 run data get entity @s data.attacks.far
data modify entity @s data.attacks.close prepend value 0
data modify entity @s data.attacks.mid prepend value 0
data modify entity @s data.attacks.far prepend value 0
