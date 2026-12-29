
#[I;931879378,292243052,-1258563984,31920157]
#加载使用次数
scoreboard objectives add bs.crossbow_use minecraft.used:minecraft.crossbow
scoreboard players set @a bs.crossbow_use 0 
scoreboard objectives add bs.crossbow_drop minecraft.dropped:minecraft.crossbow
scoreboard players set @a bs.crossbow_drop 0 
scoreboard objectives add bs.dispenser_mode dummy
scoreboard objectives add bs.jukebox_mode dummy
scoreboard objectives add bs.bless_tick dummy
scoreboard objectives add bs.armor_tick dummy

scoreboard objectives add bs.scepter_use dummy
scoreboard players set @a bs.scepter_use 0 
scoreboard objectives add bs.scepter_drop dummy
scoreboard players set @a bs.scepter_drop 0 
#加载飞行物剩余刻计数
scoreboard objectives add bs.last_ticks dummy
scoreboard objectives add bs.move_in_tick dummy
scoreboard objectives add bs.crushed dummy
scoreboard objectives add bs.cd_ticks dummy
scoreboard objectives add bs.owner_id dummy
#加载变量
scoreboard objectives add bs._val dummy
scoreboard objectives add bs.__B dummy
scoreboard objectives add bs.__C dummy
scoreboard objectives add bs.__D dummy
scoreboard objectives add bs.__E dummy
#加载进度箱

forceload add 27000 27000
fill 27000 0 27000 27000 2 27000 barrel
fill 26999 3 26999 27001 3 27001 bedrock
fill 26999 -1 26999 27001 -1 27001 bedrock
fill 26999 0 26999 27001 2 26999 bedrock
fill 26999 0 26999 26999 2 27001 bedrock
fill 27001 0 26999 27001 2 27001 bedrock
fill 26999 0 27001 27001 2 27001 bedrock
item replace block 27000 0 27000 container.0 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]
item replace block 27000 0 27000 container.1 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]
item replace block 27000 0 27000 container.2 with crossbow[custom_data={creation_scepter:1b,blockscepter:1b},custom_model_data=33550336,item_name='"创世权杖"',rarity="epic",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]


execute in the_end run forceload add 27000 27000
execute in the_end run fill 27000 0 27000 27000 2 27000 barrel
execute in the_end run fill 26999 3 26999 27001 3 27001 bedrock
execute in the_end run fill 26999 0 26999 27001 2 26999 bedrock
execute in the_end run fill 26999 0 26999 26999 2 27001 bedrock
execute in the_end run fill 27001 0 26999 27001 2 27001 bedrock
execute in the_end run fill 26999 0 27001 27001 2 27001 bedrock
execute in the_end run item replace block 27000 0 27000 container.0 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]
execute in the_end run item replace block 27000 0 27000 container.1 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]
execute in the_end run item replace block 27000 0 27000 container.2 with crossbow[custom_data={creation_scepter:1b,blockscepter:1b},custom_model_data=33550336,item_name='"创世权杖"',rarity="epic",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]

execute in the_nether run forceload add 27000 27000
execute in the_nether run fill 27000 0 27000 27000 2 27000 barrel
execute in the_nether run fill 26999 3 26999 27001 3 27001 bedrock
execute in the_nether run fill 26999 0 26999 27001 2 26999 bedrock
execute in the_nether run fill 26999 0 26999 26999 2 27001 bedrock
execute in the_nether run fill 27001 0 26999 27001 2 27001 bedrock
execute in the_nether run fill 26999 0 27001 27001 2 27001 bedrock
execute in the_nether run item replace block 27000 0 27000 container.0 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]
execute in the_nether run item replace block 27000 0 27000 container.1 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]
execute in the_nether run item replace block 27000 0 27000 container.2 with crossbow[custom_data={creation_scepter:1b,blockscepter:1b},custom_model_data=33550336,item_name='"创世权杖"',rarity="epic",hide_additional_tooltip={},enchantments={"blockscepter:damage_immunity":1}]


advancement grant @a only blockscepter:enter_game enter_game
# advancement revoke @a only blockscepter:enter_end enter_end
# advancement revoke @a only blockscepter:enter_nether enter_nether
say datapack "blockscepter-1.21.1" loaded.