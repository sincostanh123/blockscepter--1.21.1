#设置传参
execute if items entity @s weapon.offhand #blockscepter:ice run data modify storage blockscepter:args drop.user set from entity @s UUID
execute if items entity @s weapon.offhand #blockscepter:ice store result storage blockscepter:args drop.user_id int 1 run scoreboard players get @s bs.uuid0

#基岩
execute if items entity @s weapon.offhand minecraft:bedrock run function blockscepter:scepter_drop/bedrock
#tnt
execute if items entity @s weapon.offhand minecraft:tnt run function blockscepter:scepter_drop/tnt
#引雷针
execute if items entity @s weapon.offhand minecraft:lightning_rod run function blockscepter:scepter_drop/lightning_rod
#篝火
execute if items entity @s weapon.offhand minecraft:campfire run function blockscepter:scepter_drop/campfire
#酿造台
execute if items entity @s weapon.offhand minecraft:brewing_stand run function blockscepter:scepter_drop/brewing_stand
#冰
execute if items entity @s weapon.offhand #blockscepter:ice run function blockscepter:scepter_drop/ice with storage blockscepter:args drop
#雪
execute if items entity @s weapon.offhand #blockscepter:snow run function blockscepter:scepter_drop/snow_block
#音符盒
execute if items entity @s weapon.offhand note_block run function blockscepter:scepter_drop/note_block
#末影珍珠
execute if items entity @s weapon.offhand ender_pearl run function blockscepter:scepter_drop/ender_pearl
#风弹
execute if items entity @s weapon.offhand minecraft:wind_charge run function blockscepter:scepter_drop/wind_charge
