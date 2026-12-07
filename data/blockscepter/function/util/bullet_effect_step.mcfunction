#say circulate
scoreboard players set @s bs.crushed 0
$execute $(condition) block ^ ^ ^1 $(break) run scoreboard players set @s bs.crushed 1
execute if score @s bs.crushed matches 1 run kill @s

execute if score @s bs.crushed matches 0 run setblock ^ ^ ^1 air
$execute if score @s bs.crushed matches 0 run $(particle)
$execute if score @s bs.crushed matches 0 as @e[type=!item,type=!marker,dx=0,dy=0,dz=0,nbt=!{UUID:$(user)}] run $(effect)
$execute if score @s bs.crushed matches 0 as @e[type=!item,dx=0,dy=0,dz=0,nbt=!{UUID:$(user)}] run damage @s $(damage) generic by @n[nbt={UUID:$(user)}]
execute if score @s bs.crushed matches 0 run tp @s ^ ^ ^1
execute if score @s bs.crushed matches 0 run scoreboard players add @s bs.move_in_tick 1

$execute as @s at @s if score @s bs.crushed matches 0 unless score @s bs.move_in_tick matches $(v).. run function blockscepter:util/bullet_effect_step with entity @s data