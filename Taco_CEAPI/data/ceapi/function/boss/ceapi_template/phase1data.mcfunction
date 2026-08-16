#save ceapi entity score (DO NOT MODIFY)
function ceapi:global/data_manager/prepare
#name of the AJ model, also the namespace for this custom entity in the datapack
data modify storage ceapi:temp args.phasedata.basic.model set value "ceapi_template"
#tag that the core AI entity has
data modify storage ceapi:temp args.phasedata.basic.model_namespace set value "aj"
#entity type, which is also the namespace in the datapack
data modify storage ceapi:temp args.phasedata.basic.type set value "boss"
#datapack path
data modify storage ceapi:temp args.phasedata.basic.path set value "boss/ceapi_template"

#id of the bossbar to modify
data modify storage ceapi:temp args.phasedata.bossbar.id set value "ceapi_template"
#name of the bossbar
data modify storage ceapi:temp args.phasedata.bossbar.name set value [{"text":"\uE000","font":"ceapi:bossbars"},{"text":"    ","font":"default"}]
#bossbar color
data modify storage ceapi:temp args.phasedata.bossbar.color set value "red"
#bossbar max
data modify storage ceapi:temp args.phasedata.bossbar.max set value 350
#bossbar distance
data modify storage ceapi:temp args.phasedata.bossbar.distance set value 100

title @a[tag=ceapi.inbossfight] reset
title @a[tag=ceapi.inbossfight] title {"text":"BOSS FIGHT:","color":"dark_red","bold":true}
title @a[tag=ceapi.inbossfight] subtitle {"text":"Redstone Exacavator","color":"red","bold":true}

#length of music in ticks
data modify storage ceapi:temp args.phasedata.music.max set value 586
#name of the music for /playsound
data modify storage ceapi:temp args.phasedata.music.sound set value "ceapi:sfx.golem.bossmusic.phase1"
#distance for music to play
data modify storage ceapi:temp args.phasedata.music.distance set value 100
#name of the idle sfx for /playsound
#data modify storage ceapi:temp args.phasedata.idle_sound set value "sfx.boss.ceapi_template.idle"

#idle animation to play
data modify storage ceapi:temp args.phasedata.movement.idle set value "idle"
#walk animation to play
data modify storage ceapi:temp args.phasedata.movement.walk set value "walk"

#integer of which phase we are now in
data modify storage ceapi:temp args.phasedata.phase.current set value 1
#what this boss's max phase is, which basically tells the code when to actually kill the boss if it has onDeath phase transitions
data modify storage ceapi:temp args.phasedata.phase.max set value 2
#when to transition to the next phase. accepted values: "5of6", "4of6", "3of6", "2of6", "1of6", "0of6"
data modify storage ceapi:temp args.phasedata.phase.transition_type set value "3of6"

#range (spherical) to use close range attacks
data modify storage ceapi:temp args.phasedata.attacks.range_close set value 6
#range (spherical) to use far range attacks
data modify storage ceapi:temp args.phasedata.attacks.range_far set value 12
#mid-range is from close-far

#which attacks should not disable movement
data modify storage ceapi:temp args.phasedata.attacks.walking set value [99,99]

#which attacks can be used at range close
data modify storage ceapi:temp args.phasedata.attacks.close set value [1,1,2,7]
#which attacks can be used at range mid
data modify storage ceapi:temp args.phasedata.attacks.mid set value [2,3,7]
#which attacks can be used at range far
data modify storage ceapi:temp args.phasedata.attacks.far set value [3,3,7,7,7]

#odds to 1 to trigger attack at range close
data modify storage ceapi:temp args.phasedata.attacks.oddsto1_close set value 50
#odds to 1 to trigger attack at range mid
data modify storage ceapi:temp args.phasedata.attacks.oddsto1_mid set value 50
#odds to 1 to trigger attack at range far
data modify storage ceapi:temp args.phasedata.attacks.oddsto1_far set value 50

#EVERYTHING BELOW THIS POINT IS REQUIRED IN EVERY PHASEXDATA FILE!
#DO NOT CHANGE ANYTHING BELOW
#DO NOT CHANGE ANYTHING BELOW
#DO NOT CHANGE ANYTHING BELOW

#extra bossbar info
function ceapi:global/bossbar/sections/get with storage ceapi:temp args

#attack amount info
execute store result storage ceapi:temp args.phasedata.attacks.close_amount int 1 run data get storage ceapi:temp args.phasedata.attacks.close
execute store result storage ceapi:temp args.phasedata.attacks.mid_amount int 1 run data get storage ceapi:temp args.phasedata.attacks.mid
execute store result storage ceapi:temp args.phasedata.attacks.far_amount int 1 run data get storage ceapi:temp args.phasedata.attacks.far
data modify storage ceapi:temp args.phasedata.attacks.close prepend value 0
data modify storage ceapi:temp args.phasedata.attacks.mid prepend value 0
data modify storage ceapi:temp args.phasedata.attacks.far prepend value 0

function ceapi:global/data_manager/prepare
function ceapi:global/data_manager/write/send_phasedata_to_storage with storage ceapi:temp args
