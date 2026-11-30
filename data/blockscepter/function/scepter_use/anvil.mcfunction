playsound block.anvil.land

execute as @e[type=!item,type=!marker,distance=1..8,type=!player] at @s run fill ~1 ~-1 ~1 ~-1 -64 ~-1 air destroy
function blockscepter:util/cooldown_start {cd:30} 