$execute as $(ModelUUID) run function aj:$(model)/animations/$(walk)/stop
$execute as $(ModelUUID) run function aj:$(model)/animations/$(idle)/resume
scoreboard players set @s ceapi.movement.previousState 0
