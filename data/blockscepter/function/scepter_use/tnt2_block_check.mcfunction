$execute store result score #A bs.val run data get entity @s Pos[$(axis)] 100
scoreboard players set #B bs.val 100
scoreboard players operation #A bs.val %= #B bs.val
$execute if score #A bs.val matches $(range) run data merge entity @n[type=tnt,tag=blockscepter_summoned] {fuse:-1}