# summon armor_stand ^0.4 ^0.2 ^2 {NoGravity:1b,Invisible:1b,Pose:{RightArm:[-10f,0f,0f]},Tags:["blockscepter_shot_sword"]}
# data modify entity @n[tag=blockscepter_shot_sword,type=armor_stand] Rotation set from entity @s Rotation
# scoreboard players set @e[type=armor_stand,tag=blockscepter_shot_sword,distance=..4] last_ticks 20

# function blockscepter:util/swap_hand_item
# item replace block 27000 0 27000 container.0 from entity @s weapon.mainhand
# data modify block 27000 0 27000 Items[0].components."minecraft:custom_data" merge value {damage:1}
# function blockscepter:util/calc_sword_damage
# execute store result block 27000 0 27000 Items[0].components."minecraft:custom_data".damage int 1 run scoreboard players get #A _val
# data modify entity @n[tag=blockscepter_shot_sword,type=armor_stand] HandItems[0] set from block 27000 0 27000 Items[0]
# function blockscepter:util/swap_hand_item

# function blockscepter:util/cooldown_start {cd:10}



execute anchored eyes run summon item_display ^ ^ ^1 {Tags:["blockscepter_shot_sword"],item_display:"thirdperson_righthand",transformation:{right_rotation:{angle:1.4835,axis:[1d,0d,0d]},left_rotation:{angle:0,axis:[0d,1d,0d]},scale:[1d,1d,1d],translation:[0d,0d,0d]}}
# summon marker ~ ~ ~ {Tags:["blockscepter_rot_args"],data:{transformation:{right_rotation:{angle:0,axis:[1d,0d,0d]}}}}
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] Rotation set from entity @s Rotation
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item set from entity @s Inventory[{Slot:-106b}]
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data" merge value {damage:1}
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data" merge value {User:1}
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data".User set from entity @s UUID
function blockscepter:util/swap_hand_item
function blockscepter:util/calc_sword_damage
execute store result entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data".damage int 1 run scoreboard players get #A _val
function blockscepter:util/swap_hand_item

playsound entity.player.attack.crit

# kill @n[type=marker,tag=blockscepter_rot_args]
function blockscepter:util/cooldown_start {cd:10}
