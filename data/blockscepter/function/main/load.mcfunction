
#[I;931879378,292243052,-1258563984,31920157]
#加载使用次数
scoreboard objectives add crossbow_use minecraft.used:minecraft.crossbow
scoreboard players set @a crossbow_use 0 
scoreboard objectives add crossbow_drop minecraft.dropped:minecraft.crossbow
scoreboard players set @a crossbow_drop 0 
scoreboard objectives add use minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add dispenser_mode dummy
scoreboard objectives add user_yaw dummy
scoreboard objectives add user_pitch dummy
scoreboard objectives add jukebox_use dummy
scoreboard objectives add bless_tick dummy
scoreboard objectives add armor_tick dummy
scoreboard objectives add holding_creation_scepter dummy
scoreboard objectives add ability_use dummy
scoreboard objectives add ability_drop dummy

scoreboard objectives add scepter_use dummy
scoreboard players set @a scepter_use 0 
scoreboard objectives add scepter_drop dummy
scoreboard players set @a scepter_drop 0 
#加载飞行物剩余刻计数
scoreboard objectives add last_ticks dummy
scoreboard objectives add move_in_tick dummy
scoreboard objectives add crushed dummy
scoreboard objectives add cd_ticks dummy
#加载变量
scoreboard objectives add _val dummy
scoreboard objectives add __B dummy
scoreboard objectives add __C dummy
scoreboard objectives add __D dummy
scoreboard objectives add __E dummy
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


advancement grant @a only blockscepter:enter_game enter_game

advancement revoke @a only blockscepter:enter_end enter_end
advancement revoke @a only blockscepter:enter_nether enter_nether

say datapack "blockscepter-1.21.1" loaded.