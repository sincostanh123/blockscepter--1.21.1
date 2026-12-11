playsound item.blockgun.hit
execute anchored eyes positioned ^ ^-1 ^1.5 run function blockscepter:util/fill_block_sphere {r:1,block:"minecraft:air"}

particle minecraft:dust{color:[1d,1d,0.3d],scale:3} ^ ^1.6 ^2 2 1 2 0 60 force

$execute positioned ^ ^ ^2 as @e[distance=..3,nbt=!{UUID:$(user)},type=!item] run damage @s 15 generic by @n[nbt={UUID:$(user)}]
$execute as @e[distance=..3,nbt=!{UUID:$(user)},type=!item] at @s facing entity @e[nbt={UUID:$(user)},limit=1] feet run tp @s ^ ^ ^-2

function blockscepter:util/cooldown_start {cd:10}