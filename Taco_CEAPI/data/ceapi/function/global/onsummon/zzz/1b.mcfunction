#create new id
execute store result score @s ceapi.ce.id run scoreboard players add $lastused ceapi.ce.id 1
execute store result storage ceapi:summondata args.id int 1 run scoreboard players get @s ceapi.ce.id

execute unless data storage ceapi:summondata args.EntityUUID run data modify storage ceapi:summondata args.EntityUUID set from storage ceapi:summondata args.ModelUUID

#store basic data
function ceapi:global/onsummon/zzz/store_all_at_basic with storage ceapi:summondata args

#attach to teammate system
function ceapi:global/onsummon/zzz/teammate with storage ceapi:summondata args

#have all nodes on rig also reflect ceapi score, generated inside function above
function ceapi:global/onsummon/zzz/store_id_on_aj_rig with storage ceapi:summondata args

#have all locators on rig gain teammate.OwnerUUID tag
function ceapi:global/onsummon/zzz/store_teammate_on_rig_locators with storage ceapi:summondata args

#clean up
data remove storage ceapi:temp args

