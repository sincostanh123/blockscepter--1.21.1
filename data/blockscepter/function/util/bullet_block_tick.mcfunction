scoreboard players set @s bs.move_in_tick 0
$execute $(condition) block ~ ~ ~ $(break) unless block ~ ~ ~ $(block) run kill @s
$execute $(condition) block ~ ~ ~ $(break) unless block ~ ~ ~ $(block) run return fail
$execute if block ~ ~ ~ #air run setblock ~ ~ ~ $(block)
#say start

function blockscepter:util/bullet_block_step with entity @s data

scoreboard players add @s bs.last_ticks 1
$execute at @s if score @s bs.last_ticks matches $(time).. unless data entity @s data.remain run setblock ~ ~ ~ air
#$execute if score @s bs.last_ticks matches $(time).. unless data entity @s data.remain run say end
$execute if score @s bs.last_ticks matches $(time).. run $(ifcrush)
$execute if score @s bs.last_ticks matches $(time).. run kill @s

