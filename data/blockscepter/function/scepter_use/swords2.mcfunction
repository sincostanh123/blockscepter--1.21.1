scoreboard players remove @s bs.last_ticks 1
tp @s ^ ^ ^1.5
$execute as @e[nbt=!{UUID:$(User)},dx=0,dy=0,dz=0] run damage @s $(damage) generic by @n[nbt={UUID:$(User)}]
execute if score @s bs.last_ticks matches 0 run kill @s
execute unless block ~ ~ ~ #blockscepter:air run kill @s
execute unless block ^ ^ ^0.75 #blockscepter:air run kill @s
