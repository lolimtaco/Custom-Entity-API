$execute as $(ModelUUID) run function aj:$(model)/animations/$(idle)/stop
$execute as $(ModelUUID) run function aj:$(model)/animations/$(walk)/resume
scoreboard players set @s ceapi.movement.previousState 1

