$execute as $(EntityUUID) on passengers if entity @s[type=silverfish,tag=ceapi.nomover] run function ceapi:zzz/tools/attribute/nomove/off



$data remove storage ceapi:entities $(id)