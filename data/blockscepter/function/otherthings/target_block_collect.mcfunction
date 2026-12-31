summon marker ^ ^ ^ {Tags:["blockscepter_staring_block_args"]}
function blockscepter:util/staring_block_cast {distance:12}

execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s unless block ~ ~ ~ #blockscepter:unbreak if block ~ ~ ~ #blockscepter:enabled_block run function blockscepter:otherthings/target_block_loot with storage blockscepter:args use

$execute if items entity @s weapon.mainhand *[custom_data~{creation_scepter:1b}] as @n[type=marker,tag=blockscepter_staring_block_args] at @s if block ~ ~ ~ bedrock run item replace entity @n[nbt={UUID:$(user)}] weapon.offhand with bedrock
execute if items entity @s weapon.mainhand *[custom_data~{creation_scepter:1b}] as @n[type=marker,tag=blockscepter_staring_block_args] at @s if block ~ ~ ~ bedrock run setblock ~ ~ ~ air

kill @n[type=marker,tag=blockscepter_staring_block_args]
playsound item.blockgun.fill
