data modify block 27000 0 27000 Items[0] set from entity @n[type=item,nbt={Item:{id:"minecraft:crossbow"}}] Item
item replace entity @s weapon.mainhand from block 27000 0 27000 container.0
kill @e[type=item,nbt={Item:{id:"minecraft:crossbow",components:{"minecraft:custom_data":{blockscepter:1b}}}}]