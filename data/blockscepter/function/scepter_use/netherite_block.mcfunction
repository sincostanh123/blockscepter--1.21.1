
playsound item.blockgun.hit


execute positioned ^ ^1 ^1 run function blockscepter:util/fill_sphere {r:3,block:"minecraft:air"}
execute positioned ^ ^1 ^2 run function blockscepter:util/fill_sphere {r:3,block:"minecraft:air"}
execute positioned ^ ^1 ^3 run function blockscepter:util/fill_sphere {r:3,block:"minecraft:air"}

summon tnt ^ ^ ^0.5 {fuse:-1}
effect give @s resistance 1 4

# particle minecraft:explosion ^ ^1.6 ^2 2 1 2 0 50 force
particle minecraft:dust{color:[0d,0d,0d],scale:3} ^ ^1.6 ^2 2 1 2 0 80 force

$execute unless block ~ ~ ~ water as @e[distance=0.1..4,type=!item] run damage @s 10 minecraft:mob_attack by @n[nbt={UUID:$(user)},limit=1]
$execute if block ~ ~ ~ water as @e[distance=0.1..4,type=!item] run damage @s 30 minecraft:mob_attack by @n[nbt={UUID:$(user)},limit=1]

# $execute as @e[distance=..7,nbt=!{UUID:$(user)},type=!item] at @s facing entity @e[nbt={UUID:$(user)},limit=1] feet run tp @s ^ ^ ^-6

function blockscepter:util/cooldown_start {cd:40}