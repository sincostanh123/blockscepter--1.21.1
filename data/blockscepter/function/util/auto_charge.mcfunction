item replace block 27000 0 27000 container.0 from entity @s weapon.mainhand
#say charged
data modify block 27000 0 27000 Items[0].components merge value {charged_projectiles:[{id:arrow,count:1,components:{"intangible_projectile":{}}}]}
item replace entity @s weapon.mainhand from block 27000 0 27000 container.0
