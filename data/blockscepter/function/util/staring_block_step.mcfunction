tp @s ^ ^ ^0.1
scoreboard players add #t _val 1
execute as @s at @s if score #t _val <= #T _val if block ~ ~ ~ #blockscepter:air run function blockscepter:util/staring_block_step