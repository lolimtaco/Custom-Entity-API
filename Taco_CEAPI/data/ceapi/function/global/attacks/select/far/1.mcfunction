execute if data entity @s {data:{attacks:{far_amount:0}}} run return fail
$execute store result entity @s data.attacks.choice_index int 1 run random value 1..$(far_amount)
execute if data entity @s {data:{attacks:{far_amount:1}}} run data modify entity @s data.attacks.choice_index set value 1
function ceapi:global/attacks/select/far/2 with entity @s data.attacks
