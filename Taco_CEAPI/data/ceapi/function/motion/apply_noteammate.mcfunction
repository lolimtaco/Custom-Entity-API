$execute unless entity @s[tag=!teammate.$(OwnerUUID)] run return 0
$execute unless entity @s[type=player] run return run function ceapi:motion/entity {strength:$(strength)}

$scoreboard players set $strength player_motion.api.launch $(strength)0000
function player_motion:api/launch_looking
scoreboard players reset $strength player_motion.api.launch

