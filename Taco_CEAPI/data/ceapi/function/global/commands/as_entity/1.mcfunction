data modify storage ceapi:temp as_entity.EntityUUID set from entity @s data.EntityUUID
$data modify storage ceapi:temp as_entity.cmd set value "$(cmd)"
function ceapi:global/commands/as_entity/2 with storage ceapi:temp as_entity

