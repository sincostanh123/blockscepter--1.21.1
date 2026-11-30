execute if data entity @s Tags run tag @s remove blockscepter_holding_netherite_block
execute if data entity @s attributes[{id:"minecraft:generic.attack_damage"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s generic.attack_damage modifier remove netherite_block_modifier
execute if data entity @s attributes[{id:"minecraft:generic.attack_speed"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s generic.attack_speed modifier remove netherite_block_modifier
execute if data entity @s attributes[{id:"minecraft:generic.attack_knockback"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s generic.attack_knockback modifier remove netherite_block_modifier
execute if data entity @s attributes[{id:"minecraft:generic.armor"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s generic.armor modifier remove netherite_block_modifier
execute if data entity @s attributes[{id:"minecraft:generic.movement_speed"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s generic.movement_speed modifier remove netherite_block_modifier
execute if data entity @s attributes[{id:"minecraft:generic.knockback_resistance"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s generic.knockback_resistance modifier remove netherite_block_modifier
execute if data entity @s attributes[{id:"minecraft:player.entity_interaction_range"}].modifiers[{id:"minecraft:netherite_block_modifier"}] run attribute @s player.entity_interaction_range modifier remove netherite_block_modifier
