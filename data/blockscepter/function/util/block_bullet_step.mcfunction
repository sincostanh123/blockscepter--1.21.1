scoreboard players set @s bs.crushed 0
$execute $(check_mode) block ^ ^ ^1 $(breakable) unless block ^ ^ ^1 $(block) run scoreboard players set @s bs.crushed 1
$execute if data entity @s data.crush_on_entity if entity @e[nbt=!{UUID:$(user)},dx=0,dy=0,dz=0] run scoreboard players set @s bs.crushed 1
$execute if score @s bs.crushed matches 1 run $(on_crush)
execute if score @s bs.crushed matches 1 unless data entity @s data.keep_block run setblock ~ ~ ~ air
#execute if score @s bs.crushed matches 1 run say crushed
execute if score @s bs.crushed matches 1 run kill @s
execute if score @s bs.crushed matches 1 run return fail

execute if score @s bs.crushed matches 0 unless data entity @s data.leave_trail run setblock ^ ^ ^ air
$execute if score @s bs.crushed matches 0 run setblock ^ ^ ^1 $(block)
$execute if score @s bs.crushed matches 0 as @e[type=!item,type=!marker,dx=0,dy=0,dz=0,nbt=!{UUID:$(user)}] run damage @s $(damage) $(damage_type) by @a[scores={bs.uuid0=$(user_id)},limit=1]
$execute if score @s bs.crushed matches 0 as @e[type=!item,dx=0,dy=0,dz=0,nbt=!{UUID:$(user)},type=!marker] at @s run $(pass_by_entity)

execute if score @s bs.crushed matches 0 run tp @s ^ ^ ^1
execute if score @s bs.crushed matches 0 run scoreboard players add @s bs.move_in_tick 1

$execute as @s at @s if score @s bs.crushed matches 0 unless score @s bs.move_in_tick matches $(v).. run function blockscepter:util/block_bullet_step with entity @s data