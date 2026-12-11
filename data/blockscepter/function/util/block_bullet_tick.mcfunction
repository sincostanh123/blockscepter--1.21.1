scoreboard players set @s bs.move_in_tick 0
$execute $(check_mode) block ~ ~ ~ $(breakable) unless block ~ ~ ~ $(block) run kill @s
$execute $(check_mode) block ~ ~ ~ $(breakable) unless block ~ ~ ~ $(block) run return fail
$execute if block ~ ~ ~ #air run setblock ~ ~ ~ $(block)
#say start

function blockscepter:util/block_bullet_step with entity @s data

scoreboard players add @s bs.last_ticks 1
$execute at @s if score @s bs.last_ticks matches $(life_ticks).. unless data entity @s data.keep_block run setblock ~ ~ ~ air
#$execute if score @s bs.last_ticks matches $(life_ticks).. unless data entity @s data.keep_block run say end
$execute if score @s bs.last_ticks matches $(life_ticks).. run $(on_crush)
$execute if score @s bs.last_ticks matches $(life_ticks).. run kill @s

