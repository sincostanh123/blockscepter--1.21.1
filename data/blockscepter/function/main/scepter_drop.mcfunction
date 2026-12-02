#设置传参
summon marker ~ ~ ~ {Tags:["blockscepter_scepter_drop_args"],data:{user:{}}}
data modify entity @e[tag=blockscepter_scepter_drop_args,limit=1,type=marker] data.user set from entity @s UUID 

#自动补充:

#execute if items entity @s weapon.offhand * run item replace entity @s weapon.mainhand from block 27000 0 27000 container.0
#execute if items entity @s weapon.offhand * run kill @e[type=item,nbt={Item:{id:"minecraft:crossbow",components:{"minecraft:custom_data":{blockscepter:1}}}}]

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
execute if items entity @s weapon.offhand #blockscepter:ice run function blockscepter:scepter_drop/ice with entity @n[type=marker,tag=blockscepter_scepter_drop_args] data
#雪
execute if items entity @s weapon.offhand #blockscepter:snow run function blockscepter:scepter_drop/snow_block with entity @n[type=marker,tag=blockscepter_scepter_drop_args] data
#音符盒
execute if items entity @s weapon.offhand note_block run function blockscepter:scepter_drop/note_block with entity @n[type=marker,tag=blockscepter_scepter_drop_args] data
#末影珍珠
execute if items entity @s weapon.offhand ender_pearl run function blockscepter:scepter_drop/ender_pearl with entity @n[type=marker,tag=blockscepter_scepter_drop_args] data
#风弹
execute if items entity @s weapon.offhand minecraft:wind_charge run function blockscepter:scepter_drop/wind_charge with entity @n[tag=blockscepter_scepter_drop_args] data


kill @e[tag=blockscepter_scepter_drop_args,limit=1,type=marker]