#设置传参
data modify storage blockscepter:args use.user set from entity @s UUID
data modify storage blockscepter:args use.user_id set from storage blockscepter:args use.user[0]

#tnt
execute if items entity @s weapon.offhand minecraft:tnt run function blockscepter:scepter_use/tnt
#下界合金块
execute if items entity @s weapon.offhand minecraft:netherite_block run function blockscepter:scepter_use/netherite_block with storage blockscepter:args use
#基岩
execute if items entity @s weapon.offhand minecraft:bedrock run function blockscepter:scepter_use/bedrock with storage blockscepter:args use
#黑曜石
execute if items entity @s weapon.offhand minecraft:obsidian run function blockscepter:scepter_use/obsidian with storage blockscepter:args use
#红石块 
execute if items entity @s weapon.offhand minecraft:redstone_block run function blockscepter:scepter_use/redstone_block
#青金石块
execute if items entity @s weapon.offhand minecraft:lapis_block run function blockscepter:scepter_use/lapis_block
#避雷针
execute if items entity @s weapon.offhand minecraft:lightning_rod run function blockscepter:scepter_use/lightning_rod with storage blockscepter:args use
#信标
execute if items entity @s weapon.offhand minecraft:beacon run function blockscepter:scepter_use/beacon
#绿宝石块
execute if items entity @s weapon.offhand minecraft:emerald_block run function blockscepter:scepter_use/emerald_block
#地狱岩
execute if items entity @s weapon.offhand minecraft:netherrack run function blockscepter:scepter_use/netherrack with storage blockscepter:args use
#篝火
execute if items entity @s weapon.offhand minecraft:campfire run function blockscepter:scepter_use/campfire with storage blockscepter:args use
#铁砧
execute if items entity @s weapon.offhand minecraft:anvil run function blockscepter:scepter_use/anvil
#凋零骷髅头
execute if items entity @s weapon.offhand minecraft:wither_skeleton_skull run function blockscepter:scepter_use/wither_skeleton_skull
#钟
execute if items entity @s weapon.offhand minecraft:bell run function blockscepter:scepter_use/bell
#酿造台
execute if items entity @s weapon.offhand minecraft:brewing_stand run function blockscepter:scepter_use/brewing_stand
#炼药锅
execute if items entity @s weapon.offhand minecraft:cauldron run function blockscepter:scepter_use/cauldron
#冰
execute if items entity @s weapon.offhand #blockscepter:ice run function blockscepter:scepter_use/ice with storage blockscepter:args use
#雪
execute if items entity @s weapon.offhand #blockscepter:snow run function blockscepter:scepter_use/snow_block
#活塞
execute if items entity @s weapon.offhand minecraft:piston run function blockscepter:scepter_use/piston
#附魔金苹果
execute if items entity @s weapon.offhand minecraft:enchanted_golden_apple run function blockscepter:scepter_use/enchanted_golden_apple
#蜘蛛网
execute if items entity @s weapon.offhand minecraft:cobweb run function blockscepter:scepter_use/cobweb
#滴水石锥
execute if items entity @s weapon.offhand minecraft:pointed_dripstone run function blockscepter:scepter_use/pointed_dripstone
#末影珍珠
execute if items entity @s weapon.offhand minecraft:ender_pearl run function blockscepter:scepter_use/ender_pearl with storage blockscepter:args use
#橡木原木
execute if items entity @s weapon.offhand minecraft:oak_log run function blockscepter:scepter_use/oak_log
#附魔台
execute if items entity @s weapon.offhand minecraft:enchanting_table run function blockscepter:scepter_use/enchanting_table
#附魔瓶
execute if items entity @s weapon.offhand minecraft:experience_bottle run function blockscepter:scepter_use/experience_bottle
#唱片机
execute if items entity @s weapon.offhand minecraft:jukebox run function blockscepter:scepter_use/jukebox
#不死图腾
execute if items entity @s weapon.offhand minecraft:totem_of_undying run function blockscepter:scepter_use/totem_of_undying with storage blockscepter:args use
#剑
execute if items entity @s weapon.offhand #minecraft:swords run function blockscepter:scepter_use/swords
#钻石块
execute if items entity @s weapon.offhand minecraft:diamond_block run function blockscepter:scepter_use/diamond_block with storage blockscepter:args use
#金块
execute if items entity @s weapon.offhand minecraft:gold_block run function blockscepter:scepter_use/gold_block with storage blockscepter:args use
#丛林原木
execute if items entity @s weapon.offhand minecraft:jungle_log run function blockscepter:scepter_use/jungle_log
#金胡萝卜
execute if items entity @s weapon.offhand minecraft:golden_carrot run function blockscepter:scepter_use/golden_carrot
#镐
execute if items entity @s weapon.offhand #minecraft:pickaxes run function blockscepter:scepter_use/pickaxe1
#护甲
execute if items entity @s weapon.offhand #blockscepter:armor run function blockscepter:scepter_use/armor with storage blockscepter:args use
#风弹
execute if items entity @s weapon.offhand minecraft:wind_charge run function blockscepter:scepter_use/wind_charge
#发射器
execute if items entity @s weapon.offhand minecraft:dispenser run function blockscepter:scepter_use/dispenser

#创造核心
execute if items entity @s weapon.offhand minecraft:carrot_on_a_stick if data entity @s Inventory[-1].components."minecraft:custom_data".creation_core run function blockscepter:scepter_use/creation_core


#空手
execute unless items entity @s weapon.offhand * run function blockscepter:util/target_block_collect with storage blockscepter:args use
