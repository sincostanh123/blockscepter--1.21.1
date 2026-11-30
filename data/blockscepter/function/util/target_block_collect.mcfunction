summon marker ^ ^ ^ {Tags:["blockscepter_staring_block_args"]}
function blockscepter:util/staring_block_cast {distance:12}

execute as @n[type=marker,tag=blockscepter_staring_block_args] store result entity @s data.x double 1 run data get entity @s Pos[0]
$data modify entity @n[type=marker,tag=blockscepter_staring_block_args] data merge value {user:$(user)}
execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s unless block ~ ~ ~ #blockscepter:unbreak if block ~ ~ ~ #blockscepter:enabled_block run function blockscepter:util/target_block_loot with entity @s data

$execute if data entity @s SelectedItem.components."minecraft:custom_data".creation_scepter as @n[type=marker,tag=blockscepter_staring_block_args] at @s if block ~ ~ ~ bedrock run item replace entity @n[nbt={UUID:$(user)}] weapon.offhand with bedrock
execute if data entity @s SelectedItem.components."minecraft:custom_data".creation_scepter as @n[type=marker,tag=blockscepter_staring_block_args] at @s if block ~ ~ ~ bedrock run setblock ~ ~ ~ air

kill @n[type=marker,tag=blockscepter_staring_block_args]
playsound item.blockgun.fill