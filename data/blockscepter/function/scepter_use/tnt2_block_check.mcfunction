$execute store result score #A bs._val run data get entity @s Pos[$(axis)] 100
scoreboard players set #B bs._val 100
scoreboard players operation #A bs._val %= #B bs._val
$execute if score #A bs._val matches $(range) run data merge entity @n[type=tnt,tag=blockscepter_summoned] {fuse:-1}