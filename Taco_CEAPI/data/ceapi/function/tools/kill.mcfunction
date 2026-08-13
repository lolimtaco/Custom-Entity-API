function ceapi:global/bossbar/remove with entity @s data.bossbar
function ceapi:global/music/end with entity @s data.music
function ceapi:global/commands/as_model/1 {cmd:'function ceapi:tools/kill_aj with entity @s data'}
data merge entity @s {Invulnerable:0b}
data merge entity @s {Health:0f}
