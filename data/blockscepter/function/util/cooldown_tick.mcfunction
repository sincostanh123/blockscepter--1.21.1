scoreboard players remove @s bs.cd_ticks 1
execute store result storage blockscepter:args cooldown.cd int 4 run scoreboard players get @s bs.cd_ticks

function blockscepter:util/cooldown_refresh_item with storage blockscepter:args cooldown

execute if score @s bs.cd_ticks matches 0 run tag @s remove blockscepter_incd
