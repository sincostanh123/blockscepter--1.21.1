tp @s ^ ^ ^0.1
scoreboard players add #t bs._val 1
execute as @s at @s if score #t bs._val <= #T bs._val if block ~ ~ ~ #blockscepter:air run function blockscepter:util/staring_block_step