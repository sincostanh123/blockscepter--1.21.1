execute unless items entity @s weapon.mainhand *[custom_data~{blockscepter:1b}] run return fail
item replace block 27000 0 27000 container.0 from entity @s weapon.mainhand
$data modify block 27000 0 27000 Items[0].components merge value {"minecraft:damage":$(cd)}
item replace entity @s weapon.mainhand from block 27000 0 27000 container.0
