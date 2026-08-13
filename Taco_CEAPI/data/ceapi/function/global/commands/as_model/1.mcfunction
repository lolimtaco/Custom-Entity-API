data modify storage ceapi:temp as_model.ModelUUID set from entity @s data.ModelUUID
$data modify storage ceapi:temp as_model.cmd set value '$(cmd)'
function ceapi:global/commands/as_model/2 with storage ceapi:temp as_model
