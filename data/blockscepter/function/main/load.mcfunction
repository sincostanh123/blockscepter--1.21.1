
#[I;931879378,292243052,-1258563984,31920157]
#加载使用次数
scoreboard objectives add crossbow_use minecraft.used:minecraft.crossbow
scoreboard players set @a crossbow_use 0 
scoreboard objectives add crossbow_drop minecraft.dropped:minecraft.crossbow
scoreboard players set @a crossbow_drop 0 
scoreboard objectives add use minecraft.used:minecraft.carrot_on_a_stick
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
item replace block 27000 0 27000 container.0 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:explosion_immunity":1}]
item replace block 27000 0 27000 container.1 with crossbow[custom_model_data=1,custom_data={blockscepter:1b},charged_projectiles=[{id:arrow}],item_name='"权杖"',rarity="rare",hide_additional_tooltip={},enchantments={"blockscepter:explosion_immunity":1}]
item replace block 27000 0 27000 container.2 with crossbow[custom_data={creation_scepter:1b,blockscepter:1b},custom_model_data=33550336,item_name='"创世权杖"',rarity="epic",hide_additional_tooltip={},enchantments={"blockscepter:explosion_immunity":1}]

give @p written_book[written_book_content={pages:['{"text":"权杖使用方法:\\n主手持权杖,副手持物品,右键或丢弃(默认Q)使用相关功能\\n副手持创造核心右键合成创世权杖\\n测试函数：/function blockscepter:1test"}','{"text":"权杖配方：\\n合金锭 下界之星 合金锭\\n钻石 烈焰棒 钻石\\n末影之眼 风之棒 末影之眼\\n\\n创造核心配方:\\n合金块 下界之星 黑曜石\\n钻石块 草方块 磁石\\n紫珀块 龙蛋 末影之眼"}','{"text":"可用物品：\\n红石块\\n酿造台\\n下界合金块\\n不死图腾\\nTNT\\n营火\\n黑曜石\\n末影珍珠\\n金胡萝卜\\n胸甲\\n铁镐\\n避雷针\\n基岩"}','{"text":"下界岩\\n剑\\n附魔之瓶\\n凋灵骷髅头颅\\n唱片机\\n滴水石锥\\n雪块\\n冰\\n活塞\\n蜘蛛网\\n信标\\n附魔台\\n铁砧\\n炼药锅"}','{"text":"钻石块\\n金块\\n绿宝石块\\n青金石块\\n钟\\n音符盒\\n附魔金苹果\\n丛林原木\\n橡木原木\\n创造核心"}'],author:"wxxhhh",title:"使用方法"}]

advancement grant @a only blockscepter:enter_game enter_game

advancement revoke @a only blockscepter:enter_end enter_end
advancement revoke @a only blockscepter:enter_nether enter_nether

say datapack "blockscepter-1.21.1" loaded.