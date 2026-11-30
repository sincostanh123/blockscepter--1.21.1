item replace block 27000 0 27000 container.0 from entity @s[nbt={SelectedItem:{id:"minecraft:crossbow",components:{"minecraft:custom_data":{blockscepter:1b}}}}] weapon.mainhand
$data modify block 27000 0 27000 Items[0].components merge value {"minecraft:damage":$(cd)}
item replace entity @s[nbt={SelectedItem:{id:"minecraft:crossbow",components:{"minecraft:custom_data":{blockscepter:1b}}}}] weapon.mainhand from block 27000 0 27000 container.0
