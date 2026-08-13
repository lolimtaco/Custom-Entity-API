
tag @s add attacking

#play animation and let walk continue if this attack is a walking attack
$execute if data entity @s {data:{attacks:{walking:[$(choice)]}}} as $(ModelUUID) run function aj:$(model)/animations/attack$(choice)/play

#stop all other animations to play this attack
$execute unless data entity @s {data:{attacks:{walking:[$(choice)]}}} as $(ModelUUID) run function aj:$(model)/animations/attack$(choice)/tween {to_frame:0,duration:0}
