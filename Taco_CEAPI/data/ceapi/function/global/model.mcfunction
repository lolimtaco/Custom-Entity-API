#if core doesnt exist anymore while aj is active, run this error
$execute unless entity $(EntityUUID) if entity @s[tag=!deathing] run function aj:$(model)/animations/death/tween {to_frame:0,duration:0}

#make model at same position
$execute positioned as $(EntityUUID) rotated as $(EntityUUID) run tp @s ~ ~ ~ ~ 0

#entity logic loop
$execute as $(EntityUUID) at @s run function ceapi:global/entity

#entity logic on damage
$execute as $(EntityUUID) at @s if data entity @s {HurtTime:10s} run function ceapi:global/entity_onhurt with entity @s data.onhurt

