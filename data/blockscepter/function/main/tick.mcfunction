#缓存uuid
execute as @a unless score @s bs.uuid0 = @s bs.uuid0 store result score @s bs.uuid0 run data get entity @s UUID[0]
#监测：
execute as @a if items entity @s weapon.mainhand *[charged_projectiles=[]] if predicate blockscepter:holding_scepter run function blockscepter:otherthings/auto_charge

execute as @a[scores={bs.crossbow_use=1}] if predicate blockscepter:holding_scepter run scoreboard players set @s bs.scepter_use 1
execute as @a[scores={bs.crossbow_drop=1}] at @s anchored eyes if data entity @n[type=item,nbt={Item:{id:"minecraft:crossbow"}}] Item.components."minecraft:custom_data".blockscepter unless items entity @s weapon.mainhand * run scoreboard players set @s bs.scepter_drop 1
#使用
execute as @a[scores={bs.crossbow_use=1..,bs.scepter_use=1..}] at @s run function blockscepter:otherthings/remove_shot_arrow
execute as @a[scores={bs.crossbow_use=1..}] if items entity @s weapon.offhand crossbow[custom_data~{blockscepter:1b}] at @s run function blockscepter:otherthings/remove_shot_arrow
execute as @a[tag=!blockscepter_incd,scores={bs.scepter_use=1..}] at @s run function blockscepter:main/scepter_use
scoreboard players set @a[scores={bs.crossbow_use=1..}] bs.scepter_use 0 
scoreboard players set @a[scores={bs.crossbow_use=1..}] bs.crossbow_use 0 
#丢出
execute as @a[scores={bs.crossbow_drop=1..}] at @s if items entity @s weapon.offhand * unless items entity @s weapon.mainhand * run function blockscepter:otherthings/reclaim_dropped_crossbow
execute as @a[tag=!blockscepter_incd,scores={bs.scepter_drop=1..}] at @s run function blockscepter:main/scepter_drop
scoreboard players set @a bs.scepter_drop 0 
scoreboard players set @a bs.crossbow_drop 0 
#飞行物
execute as @e[tag=blockscepter_shot_sword,type=item_display] at @s run function blockscepter:scepter_use/swords2 with entity @s item.components."minecraft:custom_data"
execute as @e[tag=blockscepter_block_bullet,type=marker] run execute at @s run function blockscepter:util/block_bullet_tick with entity @s data
execute as @e[tag=blockscepter_effect_bullet,type=marker] run execute at @s run function blockscepter:util/effect_bullet_tick with entity @s data
execute as @e[type=tnt,tag=blockscepter_summoned] at @s run function blockscepter:scepter_use/tnt2
#持有效果
execute as @a at @s run function blockscepter:main/scepter_hold
#持续效果
execute as @a at @s run function blockscepter:main/scepter_effect

#cd
execute as @a[tag=blockscepter_incd] at @s run function blockscepter:util/cooldown_tick
execute as @a[tag=!blockscepter_incd] if items entity @s weapon.mainhand *[custom_data~{blockscepter:1b},damage~{damage:{min:1}}] run function blockscepter:otherthings/clear_scepter_damage



