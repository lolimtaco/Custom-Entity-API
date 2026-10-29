function ceapi:global/bossbar/remove with storage ceapi:temp args.bossbar
function ceapi:zzz/global/music/end with storage ceapi:temp args.music
data merge entity @s {Invulnerable:0b}
$execute as $(ModelUUID) run function ceapi:zzz/tools/kill_aj with storage ceapi:temp args.basic
kill @s[type=!player]
