playsound item.blockgun.hit
execute anchored eyes positioned ^ ^-1 ^1 run function blockscepter:util/fill_block_sphere {r:2,block:"minecraft:air"}
execute anchored eyes positioned ^ ^-1 ^2 run function blockscepter:util/fill_block_sphere {r:2,block:"minecraft:air"}

particle minecraft:dust{color:[0.5d,0.5d,1d],scale:3} ^ ^1.6 ^2 2 1 2 0 60 force

$execute as @e[distance=..2,nbt=!{UUID:$(user)},type=!item] run damage @s 15 generic by @n[nbt={UUID:$(user)}]
$execute as @e[distance=..4,nbt=!{UUID:$(user)},type=!item] at @s facing entity @e[nbt={UUID:$(user)},limit=1] feet run tp @s ^ ^ ^-4

function blockscepter:util/cooldown_start {cd:20}