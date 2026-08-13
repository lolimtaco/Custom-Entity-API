#apply entitydata to summoned entity
$data merge entity @s $(entitydata)

#apply CEAPI specific entitydata
data merge entity @s {CustomNameVisible:0b,DeathTime:99s,PersistenceRequired:1b,Health:1024f,active_effects:[{id:"minecraft:invisibility",amplifier:100,duration:1000000,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:1024}]}

#set ModelUUID data on summoned entity to ModelUUID from model entity
$data modify entity @s data.ModelUUID set from entity $(ModelUUID) data.ModelUUID

#save uuid of summoned entity to data.EntityUUID of summoned entity
function ceapi:tools/saveuuid {loc:"EntityUUID"}

#store entityuuid within model (symbiotic link)
$data modify entity $(ModelUUID) data.EntityUUID set from entity @s data.EntityUUID

#set current health to maxhp
$scoreboard players set @s ceapi.ce.health $(maxhp)

#owner uuid storage
$data modify entity @s data.OwnerUUID set value '$(OwnerUUID)'
$data modify entity $(ModelUUID) data.OwnerUUID set value '$(OwnerUUID)'

#apply phase1data on spawn
$function ceapi:$(path)/phase1data with entity @s data

#create the bossbar
function ceapi:global/bossbar/create with entity @s data.bossbar

#rotate model towards facing of entity
$execute rotated as $(ModelUUID) run rotate @s ~ ~

#add melee check item to entity
execute if data entity @s equipment.mainhand run enchant @s ceapi:melee_check 1
execute unless data entity @s equipment.mainhand run item replace entity @s weapon.mainhand with stick[item_model=air,enchantments={"ceapi:melee_check":1}] 1

#attach to teammate system
function ceapi:global/onsummon/zzz/teammate with entity @s data

#clean up
$data remove entity $(ModelUUID) data.summondata
data remove storage ceapi:temp onspawn

