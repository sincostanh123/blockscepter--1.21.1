summon marker ~ ~ ~ {Tags:["cd_parameter"],data:{cd:1}}
scoreboard players remove @s cd_ticks 1
execute store result entity @n[tag=cd_parameter,type=marker] data.cd int 4 run scoreboard players get @s cd_ticks

function blockscepter:tool/cd/cd3 with entity @n[tag=cd_parameter,type=marker] data

execute if score @s cd_ticks matches 0 run tag @s remove _incd
kill @n[tag=cd_parameter,type=marker]