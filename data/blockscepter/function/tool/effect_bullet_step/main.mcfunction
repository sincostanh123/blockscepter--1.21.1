#say main
scoreboard players set @s move_in_tick 0

function blockscepter:tool/effect_bullet_step/circulate with entity @s data

scoreboard players add @s last_ticks 1
#$execute if score @s last_ticks matches $(time).. run $(ifcrush)
$execute if score @s last_ticks matches $(time).. run kill @s

