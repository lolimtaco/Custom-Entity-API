data remove storage ceapi:temp args
function ceapi:global/data_manager/prepare
function ceapi:global/data_manager/read/all with storage ceapi:temp args
$data modify storage ceapi:temp args.basic.strength set value $(strength)
