summon marker ~ ~ ~ {Tags:["blockscepter_cooldown_tick_args"],data:{cd:1}}
scoreboard players remove @s bs.cd_ticks 1
execute store result entity @n[tag=blockscepter_cooldown_tick_args,type=marker] data.cd int 4 run scoreboard players get @s bs.cd_ticks

function blockscepter:util/cooldown_refresh_item with entity @n[tag=blockscepter_cooldown_tick_args,type=marker] data

execute if score @s bs.cd_ticks matches 0 run tag @s remove blockscepter_incd
kill @n[tag=blockscepter_cooldown_tick_args,type=marker]