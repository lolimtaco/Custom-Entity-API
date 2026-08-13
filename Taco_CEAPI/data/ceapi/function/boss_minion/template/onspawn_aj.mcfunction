#save model UUID to model (DO NOT MODIFY)
function ceapi:tools/saveuuid {loc:"ModelUUID"}
data modify entity @s data.summondata.ModelUUID set from entity @s data.ModelUUID

#owner system (DO NOT MODIFY)
execute if data storage ceapi:temp onspawn.OwnerUUID run data modify entity @s data.OwnerUUID set from storage ceapi:temp onspawn.OwnerUUID
execute unless data storage ceapi:temp onspawn.OwnerUUID run data modify entity @s data.OwnerUUID set from entity @s data.ModelUUID
data modify entity @s data.summondata.OwnerUUID set from entity @s data.OwnerUUID



#name of AJ model (MODIFY)
data modify entity @s data.model set value "TEMPLATE"
#the type of entity this is (MODIFY)
data modify entity @s data.summondata.type set value "boss_minion"
#datapack path (MODIFY)
data modify entity @s data.summondata.path set value "boss_minion/TEMPLATE"

#the entity this will be (MODIFY)
data modify entity @s data.summondata.entity set value "vindicator"
#the max hp of this entity (MODIFY)
data modify entity @s data.summondata.maxhp set value 350
#the entitydata for this entity (MODIFY)
data modify entity @s data.summondata.entitydata set value {Silent:1b,Health:1024f,Tags:["boss_minion","TEMPLATE_core"],CustomName:"TEMPLATE boss_minion",equipment:{feet:{id:"minecraft:air",count:1},legs:{id:"minecraft:air",count:1},chest:{id:"minecraft:air",count:1},head:{id:"minecraft:dirt",count:1,components:{"minecraft:item_model":"air"}},mainhand:{id:"minecraft:air",count:1}},attributes:[{id:"minecraft:attack_damage",base:8},{id:"minecraft:follow_range",base:50},{id:"minecraft:knockback_resistance",base:0.7},{id:"minecraft:movement_speed",base:0.22},{id:"minecraft:scale",base:2.5}]}



#copy name of AJ model to summondata (DO NOT MODIFY)
data modify entity @s data.summondata.model set from entity @s data.model
#summon the entity (DO NOT MODIFY)
function ceapi:global/onsummon/zzz/1 with entity @s data.summondata



#store model and entity uuid on all locators as well (MODIFY)
function aj:TEMPLATE/as_all_locators {command:'data modify entity @s data.ModelUUID set from entity @n[tag=aj.TEMPLATE.root] data.ModelUUID'}
function aj:TEMPLATE/as_all_locators {command:'data modify entity @s data.EntityUUID set from entity @n[tag=aj.TEMPLATE.root] data.EntityUUID'}
