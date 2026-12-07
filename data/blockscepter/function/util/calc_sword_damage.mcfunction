scoreboard players set #A bs._val 0
execute store result score #A bs._val run data get entity @s active_effects[{id:"minecraft:strength"}].amplifier
scoreboard players add #A bs._val 1
scoreboard players set #B bs._val 3
scoreboard players operation #A bs._val *= #B bs._val
scoreboard players set #B bs._val 1
execute if items entity @s weapon wooden_sword run scoreboard players set #B bs._val 4
execute if items entity @s weapon stone_sword run scoreboard players set #B bs._val 5
execute if items entity @s weapon iron_sword run scoreboard players set #B bs._val 6
execute if items entity @s weapon golden_sword run scoreboard players set #B bs._val 4
execute if items entity @s weapon diamond_sword run scoreboard players set #B bs._val 7
execute if items entity @s weapon netherite_sword run scoreboard players set #B bs._val 8
execute store result score #C bs._val run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:sharpness" 0.5
scoreboard players add #C bs._val 1
scoreboard players operation #A bs._val += #B bs._val
scoreboard players operation #A bs._val += #C bs._val