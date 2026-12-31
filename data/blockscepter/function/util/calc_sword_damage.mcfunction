scoreboard players set #A bs.val 0
execute store result score #A bs.val run data get entity @s active_effects[{id:"minecraft:strength"}].amplifier
scoreboard players add #A bs.val 1
scoreboard players set #B bs.val 3
scoreboard players operation #A bs.val *= #B bs.val
scoreboard players set #B bs.val 1
execute if items entity @s weapon wooden_sword run scoreboard players set #B bs.val 4
execute if items entity @s weapon stone_sword run scoreboard players set #B bs.val 5
execute if items entity @s weapon iron_sword run scoreboard players set #B bs.val 6
execute if items entity @s weapon golden_sword run scoreboard players set #B bs.val 4
execute if items entity @s weapon diamond_sword run scoreboard players set #B bs.val 7
execute if items entity @s weapon netherite_sword run scoreboard players set #B bs.val 8
execute store result score #C bs.val run data get entity @s SelectedItem.components."minecraft:enchantments".levels."minecraft:sharpness" 0.5
scoreboard players add #C bs.val 1
scoreboard players operation #A bs.val += #B bs.val
scoreboard players operation #A bs.val += #C bs.val