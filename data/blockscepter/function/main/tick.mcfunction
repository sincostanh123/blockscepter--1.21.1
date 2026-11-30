#监测：
execute as @a[nbt={SelectedItem:{id:"minecraft:crossbow"}}] unless data entity @s SelectedItem.components."minecraft:charged_projectiles" if data entity @s SelectedItem.components."minecraft:custom_data".blockscepter run function blockscepter:util/auto_charge

execute as @a[scores={crossbow_use=1}] if data entity @s SelectedItem.components."minecraft:custom_data".blockscepter run scoreboard players set @s scepter_use 1
execute as @a[scores={crossbow_drop=1}] at @s anchored eyes if data entity @n[type=item,nbt={Item:{id:"minecraft:crossbow"}}] Item.components."minecraft:custom_data".blockscepter unless items entity @s weapon.mainhand * run scoreboard players set @s scepter_drop 1

#使用
execute as @a[scores={crossbow_use=1..}] if score @s scepter_use matches 1 at @s run function blockscepter:util/remove_shot_arrow
execute as @a[scores={crossbow_use=1..}] if items entity @s weapon.offhand crossbow if data entity @s Inventory[-1].components."minecraft:custom_data".blockscepter at @s run function blockscepter:util/remove_shot_arrow
execute as @a[tag=!blockscepter_incd] run execute at @s if score @s scepter_use matches 1 run function blockscepter:main/scepter_use
scoreboard players set @a[scores={crossbow_use=1..}] scepter_use 0 
scoreboard players set @a[scores={crossbow_use=1..}] crossbow_use 0 
#丢出
execute as @a at @s if score @s scepter_drop matches 1 if items entity @s weapon.offhand * run function blockscepter:util/reclaim_dropped_crossbow
execute as @a[tag=!blockscepter_incd] run execute at @s if score @s scepter_drop matches 1 run function blockscepter:main/scepter_drop
scoreboard players set @a scepter_drop 0 
scoreboard players set @a crossbow_drop 0 
#飞行物
execute as @e[tag=blockscepter_shot_sword] at @s run function blockscepter:scepter_use/swords2 with entity @s item.components."minecraft:custom_data"
execute as @e[tag=blockscepter_block_bullet,type=marker] run execute at @s run function blockscepter:util/bullet_block_tick with entity @s data
execute as @e[tag=blockscepter_effect_bullet,type=marker] run execute at @s run function blockscepter:util/bullet_effect_tick with entity @s data
#持有效果
execute as @a at @s run function blockscepter:main/scepter_hold

#cd
execute as @a[tag=blockscepter_incd] at @s run function blockscepter:util/cooldown_tick

execute as @a[tag=!blockscepter_incd,nbt={SelectedItem:{id:"minecraft:crossbow",components:{"minecraft:custom_data":{blockscepter:1b}}}}] if data entity @s SelectedItem.components."minecraft:damage" unless data entity @s SelectedItem.components."minecraft:custom_data".creation_scepter run item replace entity @s weapon.mainhand from block 27000 0 27000 container.1
execute as @a[tag=!blockscepter_incd,nbt={SelectedItem:{id:"minecraft:crossbow",components:{"minecraft:custom_data":{creation_scepter:1b}}}}] if data entity @s SelectedItem.components."minecraft:damage" run item replace entity @s weapon.mainhand from block 27000 0 27000 container.2

execute as @a run function blockscepter:scepter_use/armor2
#不死图腾祝福
execute as @a[tag=blockscepter_blessed] run function blockscepter:scepter_use/totem_of_undying2

#创世权杖


