execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item] at @s run particle enchant ~ ~ ~ 0.3 0.3 0.3 0 20
playsound block.enchantment_table.use master @s ~ ~ ~ 20
#剑
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_sword"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{sharpness:5,looting:3,fire_aspect:2,sweeping_edge:3,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_sword"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{sharpness:5,looting:3,fire_aspect:2,sweeping_edge:3,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_sword"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{sharpness:5,looting:3,fire_aspect:2,sweeping_edge:3,unbreaking:3,mending:1}}}
#稿
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_pickaxe"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{fortune:3,efficiency:5,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_pickaxe"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{fortune:3,efficiency:5,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_pickaxe"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{fortune:3,efficiency:5,unbreaking:3,mending:1}}}
#斧
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_axe"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{silk_touch:1,efficiency:5,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_axe"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{silk_touch:1,efficiency:5,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_axe"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{silk_touch:1,efficiency:5,unbreaking:3,mending:1}}}
#头
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_helmet"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,aqua_affinity:2,respiration:4,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_helmet"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,aqua_affinity:2,respiration:4,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_helmet"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,aqua_affinity:2,respiration:4,unbreaking:3,mending:1}}}
#兄
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_chestplate"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_chestplate"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_chestplate"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,unbreaking:3,mending:1}}}
#腿
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_leggings"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,unbreaking:3,swift_sneak:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_leggings"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,unbreaking:3,swift_sneak:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_leggings"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,unbreaking:3,swift_sneak:3,mending:1}}}
#脚
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:iron_boots"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,depth_strider:3,soul_speed:3,feather_falling:4,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:diamond_boots"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,depth_strider:3,soul_speed:3,feather_falling:4,unbreaking:3,mending:1}}}
execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item,nbt={Item:{id:"minecraft:netherite_boots"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{protection:5,depth_strider:3,soul_speed:3,feather_falling:4,unbreaking:3,mending:1}}}

#弓
execute positioned ^0 ^1.6 ^3 as @e[distance=2.9,type=item,nbt={Item:{id:"minecraft:bow"}}] run data modify entity @s Item.components merge value {"enchantments":{levels:{"power":5,punch:2,flame:1,mending:1,unbreaking:3}}}
#弩
execute positioned ^0 ^1.6 ^3 as @e[distance=2.9,type=item,nbt={Item:{id:"minecraft:crossbow"}}] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{"minecraft:quick_charge":3,"minecraft:multishot":1,"minecraft:piercing":3}}}

#execute positioned ^ ^1.6 ^3 as @e[distance=..2.9,type=item] run data modify entity @s Item.components merge value {"minecraft:enchantments":{levels:{unbreaking:3,mending:1}}}