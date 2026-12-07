execute anchored eyes run summon item_display ^ ^ ^1 {Tags:["blockscepter_shot_sword"],item_display:"thirdperson_righthand",transformation:{right_rotation:{angle:1.4835,axis:[1d,0d,0d]},left_rotation:{angle:0,axis:[0d,1d,0d]},scale:[1d,1d,1d],translation:[0d,0d,0d]}}

data modify entity @n[tag=blockscepter_shot_sword,type=item_display] Rotation set from entity @s Rotation
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item set from entity @s Inventory[{Slot:-106b}]
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data" merge value {damage:1,User:1}
data modify entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data".User set from entity @s UUID

function blockscepter:util/swap_hand_item
function blockscepter:util/calc_sword_damage
execute store result entity @n[tag=blockscepter_shot_sword,type=item_display] item.components."minecraft:custom_data".damage int 1 run scoreboard players get #A bs._val
function blockscepter:util/swap_hand_item

playsound entity.player.attack.crit
function blockscepter:util/cooldown_start {cd:10}
