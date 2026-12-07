#下界合金块
execute as @a[tag=!blockscepter_holding_netherite_block] if predicate blockscepter:holding_netherite_scepter run function blockscepter:scepter_hold/netherite_block1
execute as @a[tag=blockscepter_holding_netherite_block] unless predicate blockscepter:holding_netherite_scepter run function blockscepter:scepter_hold/netherite_block2


#营火
execute as @a[nbt={SelectedItem:{id:"minecraft:crossbow"}}] if data entity @s SelectedItem.components."minecraft:custom_data".blockscepter if items entity @s weapon.offhand campfire run function blockscepter:scepter_hold/campfire2


#创世权杖
execute as @a[tag=!blockscepter_holding_creation_scepter] if predicate blockscepter:have_creation_scepter run function blockscepter:scepter_hold/creation_core1
execute as @a[tag=blockscepter_holding_creation_scepter] unless predicate blockscepter:have_creation_scepter run function blockscepter:scepter_hold/creation_core2
execute as @a[nbt={SelectedItem:{id:"minecraft:crossbow"}}] if data entity @s SelectedItem.components."minecraft:custom_data".creation_scepter run scoreboard players set @s bs.bless_tick 4800

#if data entity @s SelectedItem.components."minecraft:custom_data".blockscepter 