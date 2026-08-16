#0/6 is always 0
data modify storage ceapi:temp args.phasedata.bossbar.0of6 set value 0

#6/6 is always the max because duh bro
execute store result storage ceapi:temp args.phasedata.bossbar.6of6 int 1 run data get storage ceapi:temp args.phasedata.bossbar.max

function ceapi:global/bossbar/sections/get1of6 with storage ceapi:temp args.phasedata.bossbar
function ceapi:global/bossbar/sections/get2of6 with storage ceapi:temp args.phasedata.bossbar
function ceapi:global/bossbar/sections/get3of6 with storage ceapi:temp args.phasedata.bossbar
function ceapi:global/bossbar/sections/get4of6 with storage ceapi:temp args.phasedata.bossbar
function ceapi:global/bossbar/sections/get5of6 with storage ceapi:temp args.phasedata.bossbar
