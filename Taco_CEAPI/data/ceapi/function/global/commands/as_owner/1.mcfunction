data modify storage ceapi:temp as_owner.OwnerUUID set from entity @s data.OwnerUUID
$data modify storage ceapi:temp as_owner.cmd set value "$(cmd)"
function ceapi:global/commands/as_owner/2 with storage ceapi:temp as_owner

