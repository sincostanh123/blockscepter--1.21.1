summon marker ^ ^ ^ {Tags:["staring_marker"]}
function blockscepter:tool/staring_block/main {distance:12}

execute as @n[type=marker,tag=staring_marker] store result entity @s data.x double 1 run data get entity @s Pos[0]
$data modify entity @n[type=marker,tag=staring_marker] data merge value {user:$(user)}
execute as @n[type=marker,tag=staring_marker] at @s unless block ~ ~ ~ #blockscepter:unbreak if block ~ ~ ~ #blockscepter:enabled_block run function blockscepter:tool/get_block/2 with entity @s data

$execute if data entity @s SelectedItem.components."minecraft:custom_data".creation_scepter as @n[type=marker,tag=staring_marker] at @s if block ~ ~ ~ bedrock run item replace entity @n[nbt={UUID:$(user)}] weapon.offhand with bedrock
execute if data entity @s SelectedItem.components."minecraft:custom_data".creation_scepter as @n[type=marker,tag=staring_marker] at @s if block ~ ~ ~ bedrock run setblock ~ ~ ~ air

kill @n[type=marker,tag=staring_marker]
playsound item.blockgun.fill