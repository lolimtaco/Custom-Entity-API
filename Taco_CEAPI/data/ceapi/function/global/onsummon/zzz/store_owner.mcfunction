execute unless entity @s[type=player] if score @s ceapi.ce.id matches 1.. run function ceapi:global/data_manager/prepare
execute unless entity @s[type=player] if score @s ceapi.ce.id matches 1.. run function ceapi:global/onsummon/zzz/owner_to_temp with storage ceapi:temp args
execute unless entity @s[type=player] if score @s ceapi.ce.id matches 1.. run return 0

function ceapi:tools/uuid/generate
data modify storage ceapi:summondata args.OwnerUUID set from storage gu:main out
